# Admin Dashboard Guide

Complete guide for the React admin dashboard.

## Features

- **Dashboard Overview**
  - Total users statistics
  - Broadcast statistics
  - Active reminders count
  - Real-time analytics

- **Broadcast Management**
  - Create and send broadcasts
  - Schedule broadcasts
  - Rich media support (images, links)
  - Delivery tracking
  - Read receipts

- **User Management**
  - View all users
  - User activity tracking
  - Admin privileges management

- **Analytics & Reports**
  - Delivery statistics
  - Daily/Monthly/Yearly reports
  - Export to CSV/PDF
  - Charts and graphs

## Tech Stack

- **React 18** - UI framework
- **TypeScript** - Type safety
- **Material-UI (MUI)** - Component library
- **React Router** - Navigation
- **Axios** - HTTP client
- **Recharts** - Data visualization
- **Vite** - Build tool

## Project Structure

```
admin-dashboard/
├── src/
│   ├── components/      # Reusable components
│   │   ├── Layout.tsx
│   │   ├── BroadcastForm.tsx
│   │   └── AnalyticsChart.tsx
│   ├── pages/           # Page components
│   │   ├── LoginPage.tsx
│   │   ├── DashboardPage.tsx
│   │   ├── BroadcastsPage.tsx
│   │   ├── UsersPage.tsx
│   │   └── AnalyticsPage.tsx
│   ├── contexts/        # React contexts
│   │   └── AuthContext.tsx
│   ├── services/        # API services
│   │   ├── api.ts
│   │   ├── authService.ts
│   │   └── broadcastService.ts
│   ├── types/           # TypeScript types
│   │   └── index.ts
│   ├── utils/           # Utility functions
│   │   └── helpers.ts
│   ├── App.tsx          # Main app component
│   └── main.tsx         # Entry point
├── public/              # Static assets
├── index.html          # HTML template
├── vite.config.ts      # Vite configuration
└── package.json        # Dependencies
```

## Getting Started

### Installation

```bash
cd admin-dashboard
npm install
```

### Development

```bash
npm run dev
```

Navigate to `http://localhost:3001`

### Build

```bash
npm run build
```

Output in `dist/` directory.

## Authentication

### Login Flow

1. User enters credentials
2. API validates and returns JWT token
3. Token stored in localStorage
4. Token included in all subsequent requests
5. Auto-logout on token expiration

### Implementation

```typescript
// AuthContext.tsx
const login = async (email: string, password: string) => {
  const response = await authService.login(email, password);
  localStorage.setItem('authToken', response.token);
  setUser(response.user);
  navigate('/');
};

const logout = () => {
  localStorage.removeItem('authToken');
  setUser(null);
  navigate('/login');
};
```

### Protected Routes

```typescript
function PrivateRoute({ children }: { children: React.ReactNode }) {
  const { user } = useAuth();
  return user ? <>{children}</> : <Navigate to="/login" />;
}
```

## API Integration

### API Service

```typescript
// services/api.ts
import axios from 'axios';

const api = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL,
});

// Request interceptor - add auth token
api.interceptors.request.use((config) => {
  const token = localStorage.getItem('authToken');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Response interceptor - handle errors
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      localStorage.removeItem('authToken');
      window.location.href = '/login';
    }
    return Promise.reject(error);
  }
);
```

### Making API Calls

```typescript
// services/broadcastService.ts
export const getBroadcasts = async (page = 1, limit = 20) => {
  const response = await api.get('/broadcasts', {
    params: { page, limit },
  });
  return response.data;
};

export const createBroadcast = async (data: BroadcastData) => {
  const response = await api.post('/broadcasts', data);
  return response.data;
};
```

## Broadcast Management

### Creating a Broadcast

```typescript
interface BroadcastFormData {
  title: string;
  message: string;
  imageUrl?: string;
  linkUrl?: string;
  openInApp?: boolean;
  scheduledAt?: string;
}

const handleSubmit = async (data: BroadcastFormData) => {
  try {
    await broadcastService.createBroadcast(data);
    enqueueSnackbar('Broadcast sent successfully', { variant: 'success' });
    navigate('/broadcasts');
  } catch (error) {
    enqueueSnackbar('Failed to send broadcast', { variant: 'error' });
  }
};
```

### Broadcast Form Component

```typescript
function BroadcastForm() {
  const [formData, setFormData] = useState<BroadcastFormData>({
    title: '',
    message: '',
  });

  return (
    <form onSubmit={handleSubmit}>
      <TextField
        label="Title"
        value={formData.title}
        onChange={(e) => setFormData({ ...formData, title: e.target.value })}
        required
      />
      <TextField
        label="Message"
        value={formData.message}
        onChange={(e) => setFormData({ ...formData, message: e.target.value })}
        multiline
        rows={4}
        required
      />
      <TextField
        label="Image URL"
        value={formData.imageUrl}
        onChange={(e) => setFormData({ ...formData, imageUrl: e.target.value })}
      />
      <Button type="submit">Send Broadcast</Button>
    </form>
  );
}
```

### Image Upload

```typescript
const handleImageUpload = async (file: File) => {
  const formData = new FormData();
  formData.append('file', file);

  try {
    const response = await api.post('/upload', formData, {
      headers: { 'Content-Type': 'multipart/form-data' },
    });
    setFormData({ ...formData, imageUrl: response.data.url });
  } catch (error) {
    enqueueSnackbar('Upload failed', { variant: 'error' });
  }
};
```

## Analytics

### Dashboard Statistics

```typescript
const DashboardPage = () => {
  const [stats, setStats] = useState({
    totalUsers: 0,
    broadcastsSent: 0,
    activeReminders: 0,
  });

  useEffect(() => {
    fetchDashboardStats();
  }, []);

  const fetchDashboardStats = async () => {
    const data = await analyticsService.getDashboardStats();
    setStats(data);
  };

  return (
    <Grid container spacing={3}>
      <Grid item xs={12} md={4}>
        <Paper>
          <Typography variant="h6">Total Users</Typography>
          <Typography variant="h3">{stats.totalUsers}</Typography>
        </Paper>
      </Grid>
      {/* More stats */}
    </Grid>
  );
};
```

### Charts with Recharts

```typescript
import { LineChart, Line, XAxis, YAxis, Tooltip, ResponsiveContainer } from 'recharts';

function DeliveryChart({ data }: { data: AnalyticsData[] }) {
  return (
    <ResponsiveContainer width="100%" height={300}>
      <LineChart data={data}>
        <XAxis dataKey="date" />
        <YAxis />
        <Tooltip />
        <Line type="monotone" dataKey="delivered" stroke="#8884d8" />
        <Line type="monotone" dataKey="failed" stroke="#ff0000" />
      </LineChart>
    </ResponsiveContainer>
  );
}
```

### Export Reports

```typescript
const exportToCSV = (data: any[]) => {
  const csv = data.map(row => Object.values(row).join(',')).join('\n');
  const blob = new Blob([csv], { type: 'text/csv' });
  const url = window.URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = 'report.csv';
  a.click();
};
```

## User Management

### User List Component

```typescript
function UsersPage() {
  const [users, setUsers] = useState([]);
  const [page, setPage] = useState(1);

  useEffect(() => {
    fetchUsers();
  }, [page]);

  const fetchUsers = async () => {
    const data = await userService.getUsers(page);
    setUsers(data.users);
  };

  return (
    <TableContainer>
      <Table>
        <TableHead>
          <TableRow>
            <TableCell>Email</TableCell>
            <TableCell>Display Name</TableCell>
            <TableCell>Created At</TableCell>
            <TableCell>Actions</TableCell>
          </TableRow>
        </TableHead>
        <TableBody>
          {users.map(user => (
            <TableRow key={user.id}>
              <TableCell>{user.email}</TableCell>
              <TableCell>{user.displayName}</TableCell>
              <TableCell>{formatDate(user.createdAt)}</TableCell>
              <TableCell>
                <IconButton onClick={() => viewUser(user.id)}>
                  <Visibility />
                </IconButton>
              </TableCell>
            </TableRow>
          ))}
        </TableBody>
      </Table>
    </TableContainer>
  );
}
```

## Styling

### Theme Customization

```typescript
// main.tsx
const theme = createTheme({
  palette: {
    primary: {
      main: '#6200EE',
    },
    secondary: {
      main: '#03DAC6',
    },
  },
  typography: {
    fontFamily: 'Roboto, Arial, sans-serif',
  },
});
```

### Custom Components

```typescript
import { styled } from '@mui/material/styles';

const StyledCard = styled(Paper)(({ theme }) => ({
  padding: theme.spacing(2),
  marginBottom: theme.spacing(2),
  '&:hover': {
    boxShadow: theme.shadows[4],
  },
}));
```

## Error Handling

### Global Error Boundary

```typescript
class ErrorBoundary extends React.Component {
  componentDidCatch(error: Error, errorInfo: React.ErrorInfo) {
    console.error('Error caught by boundary:', error, errorInfo);
  }

  render() {
    if (this.state.hasError) {
      return <h1>Something went wrong.</h1>;
    }
    return this.props.children;
  }
}
```

### API Error Handling

```typescript
try {
  await api.post('/broadcasts', data);
} catch (error: any) {
  const message = error.response?.data?.message || 'An error occurred';
  enqueueSnackbar(message, { variant: 'error' });
}
```

## Performance Optimization

### Code Splitting

```typescript
import { lazy, Suspense } from 'react';

const BroadcastsPage = lazy(() => import('./pages/BroadcastsPage'));

function App() {
  return (
    <Suspense fallback={<CircularProgress />}>
      <BroadcastsPage />
    </Suspense>
  );
}
```

### Memoization

```typescript
const MemoizedChart = React.memo(DeliveryChart);

const expensiveCalculation = useMemo(() => {
  return data.reduce((sum, item) => sum + item.value, 0);
}, [data]);
```

## Testing

### Unit Tests (Jest)

```typescript
import { render, screen } from '@testing-library/react';
import LoginPage from './LoginPage';

test('renders login form', () => {
  render(<LoginPage />);
  expect(screen.getByLabelText(/email/i)).toBeInTheDocument();
  expect(screen.getByLabelText(/password/i)).toBeInTheDocument();
});
```

## Deployment

See [DEPLOYMENT.md](./DEPLOYMENT.md) for deployment instructions.

## Best Practices

1. **Type Safety**
```typescript
interface User {
  id: string;
  email: string;
  displayName?: string;
}
```

2. **Error Boundaries**
```typescript
<ErrorBoundary>
  <App />
</ErrorBoundary>
```

3. **Loading States**
```typescript
{loading ? <CircularProgress /> : <DataTable data={data} />}
```

4. **Accessibility**
```typescript
<Button aria-label="Send broadcast">Send</Button>
```

5. **Environment Variables**
```typescript
const apiUrl = import.meta.env.VITE_API_BASE_URL;
```

## Troubleshooting

### Build Errors

```bash
# Clear cache
rm -rf node_modules dist
npm install
npm run build
```

### CORS Issues

Add backend URL to CORS whitelist in backend configuration.

### Authentication Issues

Check:
- Token in localStorage
- Token expiration
- API endpoint configuration

## Further Reading

- [React Documentation](https://react.dev/)
- [Material-UI](https://mui.com/)
- [TypeScript](https://www.typescriptlang.org/)
- [Vite](https://vitejs.dev/)
