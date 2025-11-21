
# SafeLab DEV Bootstrap

Generated: 2025-09-21T14:58:53.054302Z

## Steps

1. Install Firebase CLI
```bash
npm i -g firebase-tools
firebase login
```

2. Link your dev project
```bash
firebase use --add
```

3. Deploy rules and indexes
```bash
firebase deploy --only firestore:rules,firestore:indexes,storage
```

4. Create initial data in Firestore Console:
- Collection: users
  - Document: {uid}
    - email: "admin.dev@safelab.cd"
    - role: "admin"

5. Test login and Firestore security
