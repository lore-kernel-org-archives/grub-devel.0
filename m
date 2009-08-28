Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh5iq-0004r2-FJ
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 13:58:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh5io-0004pN-MV
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:58:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh5ik-0004ji-OW
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:58:46 -0400
Received: from [199.232.76.173] (port=33664 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh5ik-0004jF-H5
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:58:42 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:54142)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mh5ij-0006nV-Q1
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:58:42 -0400
Received: from [85.180.33.51] (e180033051.adsl.alicedsl.de [85.180.33.51])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1Mh5ih3r0L-000CqL; Fri, 28 Aug 2009 19:58:40 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090828162828.GB14976@thorin>
References: <1251463992.2547.24.camel@fz.local> <20090828162828.GB14976@thorin>
Content-Type: multipart/mixed; boundary="=-ZjypZ8xUfAmV9VxfpjlF"
Date: Fri, 28 Aug 2009 19:58:39 +0200
Message-Id: <1251482319.2547.48.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.91 
X-Provags-ID: V01U2FsdGVkX18iUkEK+SJ4fQERuMYVlov9H5NB81mNc1eGPRk
	HVI5gTHHdHtJmnuXDE/8AICbJQRK/1m3u7znZZMG7eZq6w8oyl
	mxTuFcMynWpLYq6tOVuTicLFcZE3VjZ
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATH] grub-mkrelpath
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Aug 2009 17:58:47 -0000


--=-ZjypZ8xUfAmV9VxfpjlF
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Am Freitag, den 28.08.2009, 18:28 +0200 schrieb Robert Millan:
> On Fri, Aug 28, 2009 at 02:53:12PM +0200, Felix Zielcke wrote:
> > +      if (stat (buf, &st) < 0)
> > +	grub_util_error ("can not stat %s", buf);
> 
> We should give a reason.  E.g:
> 
>   grub_util_error ("can not stat %s: %s", p, strerror (errno));

Ok done.

> Also, I believe some of the comments in the old shell function
> (e.g. the one about trailing slash) would still make sense in the
> new one.

I added now a few comments.
Good catch with the trailing slashes. If realpath isn't used, it did
output ones. Fixed now.

> If you can fix these two things, it looks ok for commit.  Thanks.

You're welcome.
I also fixed now the handling of relative paths, that was broken.
Oh and I changed some `x = xmalloc () ; strcpy (x,y)' to strdup.
I think that's easier to read.

Would be nice if you could have another quick lock, especially if the
comments are now okay.
Nice that you didn't had a problem with my 4 char pointers. I don't like
that much but I haven't a better idea for them.

-- 
Felix Zielcke
Proud Debian Maintainer

--=-ZjypZ8xUfAmV9VxfpjlF
Content-Disposition: attachment; filename="grub-mkrelpath.diff.2"
Content-Type: text/plain; name="grub-mkrelpath.diff.2"; charset="UTF-8"
Content-Transfer-Encoding: 7bit

2009-08-28  Felix Zielcke  <fzielcke@z-51.de>

	* conf/common.rmk (bin_UTILITIES): Add grub-mkrelpath.
	(grub_mkrelpath_SOURCES): New variable.
	* configure.ac (AC_CHECK_FUNCS): Add realpath.
	* util/grub-mkconfig_lib.in (make_system_path_relative_to_its_root):
	Use grub-mkrelpath.
	* util/grub-mkrelpath.c: New file.

diff --git a/conf/common.rmk b/conf/common.rmk
index 6d76746..9a2dc4c 100644
--- a/conf/common.rmk
+++ b/conf/common.rmk
@@ -55,6 +55,10 @@ grub_mkfont_CFLAGS = $(freetype_cflags)
 grub_mkfont_LDFLAGS = $(freetype_libs)
 endif
 
+# For grub-mkrelpath.
+bin_UTILITIES += grub-mkrelpath
+grub_mkrelpath_SOURCES = util/grub-mkrelpath.c util/misc.c
+
 # For the parser.
 grub_script.tab.c grub_script.tab.h: script/sh/parser.y
 	$(YACC) -d -p grub_script_yy -b grub_script $(srcdir)/script/sh/parser.y
diff --git a/configure.ac b/configure.ac
index 549b35c..ee5ebb1 100644
--- a/configure.ac
+++ b/configure.ac
@@ -172,7 +172,7 @@ if test x$grub_cv_apple_cc = xyes ; then
 fi
 
 # Check for functions.
-AC_CHECK_FUNCS(posix_memalign memalign asprintf)
+AC_CHECK_FUNCS(posix_memalign memalign asprintf realpath)
 
 #
 # Check for target programs.
diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
index 2385b08..c8d2736 100644
--- a/util/grub-mkconfig_lib.in
+++ b/util/grub-mkconfig_lib.in
@@ -32,49 +32,7 @@ grub_warn ()
 
 make_system_path_relative_to_its_root ()
 {
-  path=$1
-  # abort if file doesn't exist
-  if test -e $path ; then : ;else
-    return 1
-  fi
-
-  # canonicalize
-  if path=`readlink -f $path` ; then : ; else
-    return 1
-  fi
-
-  # if not a directory, climb up to the directory containing it
-  if test -d $path ; then
-    dir=$path
-  else
-    dir=`echo $path | sed -e "s,/[^/]*$,,g"`
-  fi
-
-  num=`stat -c %d $dir`
-
-  # this loop sets $dir to the root directory of the filesystem we're inspecting
-  while : ; do
-    parent=`readlink -f $dir/..`
-    if [ "x`stat -c %d $parent`" = "x$num" ] ; then : ; else
-      # $parent is another filesystem; we found it.
-      break
-    fi
-    if [ "x$dir" = "x/" ] ; then
-      # / is our root.
-      break
-    fi
-    dir=$parent
-  done
-
-  # This function never prints trailing slashes (so that its output can be
-  # appended a slash unconditionally).  Each slash in $dir is considered a
-  # preceding slash, and therefore the root directory is an empty string.
-  if [ "$dir" = "/" ] ; then
-    dir=""
-  fi
-
-  # XXX: This fails if $dir contains ','.
-  path=`echo "$path" | sed -e "s,^$dir,,g"` || return 1
+  path = "`grub-mkrelpath $1`"
 
   case "`uname 2>/dev/null`" in
     CYGWIN*)
diff --git a/util/grub-mkrelpath.c b/util/grub-mkrelpath.c
index e69de29..f1ad191 100644
--- a/util/grub-mkrelpath.c
+++ b/util/grub-mkrelpath.c
@@ -0,0 +1,214 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2009 Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <config.h>
+#include <grub/util/misc.h>
+#include <errno.h>
+#include <limits.h>
+#include <stdlib.h>
+#include <sys/types.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <stdint.h>
+#include <string.h>
+#include <getopt.h>
+
+static struct option options[] =
+  {
+    {"help", no_argument, 0, 'h'},
+    {"version", no_argument, 0, 'V'},
+  };
+#undef HAVE_REALPATH
+
+/* This function never prints trailing slashes (so that its output
+   can be appended a slash unconditionally).  */
+char *
+make_system_path_relative_to_its_root (const char *path)
+{
+  struct stat st;
+  char *p, *buf, *buf2, *buf3;
+  uintptr_t offset = 0;
+  dev_t num;
+  size_t len;
+
+#ifdef HAVE_REALPATH
+  /* canonicalize.  */
+  p = realpath (path, NULL);
+
+  if (p == NULL) 
+    {
+      if (errno != EINVAL)
+	grub_util_error ("failed to get realpath of %s", path);
+      else
+	grub_util_error ("realpath not supporting (path, NULL)");
+    }
+  len = strlen (p) + 1;
+  buf = strdup (p);
+  free (p);
+#else /* ! HAVE_REALPATH */
+  grub_util_warn ("grub-mkrelpath might not work on your OS correctly.");
+  /* make relative path absolute.  */
+  if (*path != '/')
+    {
+      len = 1024;
+      buf2 = xmalloc (len);
+      do
+	{
+	  buf2 = getcwd (buf2, len);
+	  if (buf2 == NULL)
+	    {
+	      if (errno != ERANGE)
+		grub_util_error ("can not get current working directory");
+	      else
+		len *= 2;
+	      buf2 = xrealloc (buf2, len);
+	    }
+	} while (buf2 == NULL);
+      buf = xmalloc (strlen (path) + strlen (buf2) + 1);
+      strcpy (buf, buf2);
+      strcat (buf, "/");
+      strcat (buf, path);
+    }
+  else
+      buf = strdup (path);
+#endif /* ! HAVE_REALPATH */
+
+  if (stat (buf, &st) < 0)
+    grub_util_error ("can not stat %s: %s", buf, strerror (errno));
+
+  buf2 = strdup (buf);
+  num = st.st_dev;
+
+  /* This loop sets offset to the number of chars of the root
+     directory we're inspecting.  */
+  while (1)
+    {
+      p = strrchr (buf, '/');
+      if (p == NULL)
+	grub_util_error ("FIXME: no / in buf. (make_system_path_relative_to_its_root)");
+      if (p != buf)
+	*p = 0;
+      else
+	*++p = 0;
+
+      if (stat (buf, &st) < 0)
+	grub_util_error ("can not stat %s: %s", buf, strerror (errno));
+
+      /* buf is another filesystem; we found it.  */
+      if (st.st_dev != num)
+	break;
+
+      offset = p - buf;
+      /* offset == 1 means root directory.  */
+      if (offset == 1)
+	{
+	  free (buf);
+	  len = strlen (buf2);
+	  while (buf2[len - 1] == '/' && len > 1)
+	    {
+	      buf2[len - 1] = '\0';
+	      len--;
+	    }
+	  return buf2;
+	}
+    }
+  free (buf);
+  buf3 = strdup (buf2 + offset);
+  free (buf2);
+
+  len = strlen (buf3);
+  while (buf2[len - 1] == '/' && len > 1)
+    {
+      buf2[len - 1] = '\0';
+      len--;
+    }
+    
+  return buf3;
+}
+
+static void
+usage (int status)
+{
+  if (status)
+    fprintf (stderr, "Try ``grub-mkrelpath --help'' for more information.\n");
+  else
+    printf ("\
+Usage: grub-mkrelpath [OPTIONS] PATH\n\
+\n\
+Make a system path relative to it's root.\n\
+\n\
+Options:\n\
+  -h, --help                display this message and exit\n\
+  -V, --version             print version information and exit\n\
+\n\
+Report bugs to <%s>.\n", PACKAGE_BUGREPORT);
+
+  exit (status);
+}
+
+int
+main (int argc, char *argv[])
+{
+  char *argument, *relpath;
+
+  progname = "grub-mkrelpath";
+
+  /* Check for options.  */
+  while (1)
+    {
+      int c = getopt_long (argc, argv, "hV", options, 0);
+
+      if (c == -1)
+	break;
+      else
+	switch (c)
+	  {
+	  case 'h':
+	    usage (0);
+	    break;
+
+	  case 'V':
+	    printf ("%s (%s) %s\n", progname, PACKAGE_NAME, PACKAGE_VERSION);
+	    return 0;
+
+	  default:
+	    usage (1);
+	    break;
+	  }
+    }
+
+  if (optind >= argc)
+    {
+      fprintf (stderr, "No path is specified.\n");
+      usage (1);
+    }
+
+  if (optind + 1 != argc)
+    {
+      fprintf (stderr, "Unknown extra argument `%s'.\n", argv[optind + 1]);
+      usage (1);
+    }
+
+  argument = argv[optind];
+
+  relpath = make_system_path_relative_to_its_root (argument);
+  printf ("%s\n",relpath);
+  free (relpath);
+
+  return 0;
+}

--=-ZjypZ8xUfAmV9VxfpjlF--



