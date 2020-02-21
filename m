Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j5G1c-0002a8-LB
	for mharc-grub-devel@gnu.org; Fri, 21 Feb 2020 16:39:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35317)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pjones@redhat.com>) id 1j5G1X-0002Zt-GX
 for grub-devel@gnu.org; Fri, 21 Feb 2020 16:39:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pjones@redhat.com>) id 1j5G1T-0002kM-4u
 for grub-devel@gnu.org; Fri, 21 Feb 2020 16:39:51 -0500
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:54965
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pjones@redhat.com>) id 1j5G1S-0002jS-VM
 for grub-devel@gnu.org; Fri, 21 Feb 2020 16:39:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1582321185;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NWqwaJAnJ4IODP3jlFhm8W4T8TIASm7sz/5PSZbZB+0=;
 b=D0OxzvC3pOGMcw0lFznEpyuzK2yJ0aQCQmdlUBEbvs6WSrzgx6V/QsFMsE8NvGIUg1c4Rv
 0akSsuKXUqA6HTcBdZOoNd5+e1lOmND/dNB38vJNMZI19KksFvi7ZRDtXh1xRglHBzgGGU
 mZcsn/HsFwU0hrKkWHLtycgNngRRSjU=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-140-gsTIRXe0NCuqfpqOR_06uw-1; Fri, 21 Feb 2020 16:39:41 -0500
X-MC-Unique: gsTIRXe0NCuqfpqOR_06uw-1
Received: from smtp.corp.redhat.com (int-mx07.intmail.prod.int.phx2.redhat.com
 [10.5.11.22])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id ECECC100550E;
 Fri, 21 Feb 2020 21:39:40 +0000 (UTC)
Received: from trillian.uncooperative.org.com (dhcp-10-20-1-15.bss.redhat.com
 [10.20.1.15])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 443D510027A7;
 Fri, 21 Feb 2020 21:39:40 +0000 (UTC)
From: Peter Jones <pjones@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
	Peter Jones <pjones@redhat.com>
Subject: [PATCH] Make grub_strtol() "end" pointers have safer const
 qualifiers. (v2)
Date: Fri, 21 Feb 2020 16:39:33 -0500
Message-Id: <20200221213933.4037035-1-pjones@redhat.com>
In-Reply-To: <20200221213559.7s3slg3vjmr34g5c@redhat.com>
References: <20200221213559.7s3slg3vjmr34g5c@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.84 on 10.5.11.22
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.61
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 21 Feb 2020 21:39:55 -0000

Currently the string functions grub_strtol(), grub_strtoul(), and
grub_strtoull() don't declare the "end" pointer in such a way as to
require the pointer itself or the character array to be immutable to the
implementation, nor does the C standard do so in its similar functions,
though it does require us not to change any of it.

The typical declarations of these functions follow this pattern:

long
strtol(const char * restrict nptr, char ** restrict endptr, int base);

Much of the reason for this is historic, and a discussion of that
follows below, after the explanation of this change.  (GRUB currently
does not include the "restrict" qualifiers, and we name the arguments a
bit differently.)

The implementation is semantically required to treat the character array
as immutable, but such accidental modifications aren't stopped by the
compiler, and the semantics for both the callers and the implementation
of these functions are sometimes also helped by adding that requirement.

This patch changes these declarations to follow this pattern instead:

long
strtol(const char * restrict nptr,
       const char ** const restrict endptr,
       int base);

This means that if any modification to these functions accidentally
introduces either an errant modification to the underlying character
array, or an accidental assignment to endptr rather than *endptr, the
compiler should generate an error.  (The two uses of "restrict" in this
case basically mean strtol() isn't allowed to modify the character array
by going through *endptr, and endptr isn't allowed to point inside the
array.)

It also means the typical use case changes to:

  char *s =3D ...;
  const char *end;
  long l;

  l =3D strtol(s, &end, 10);

Or even:

  const char *p =3D str;
  while (p && *p) {
=09  long l =3D strtol(p, &p, 10);
=09  ...
  }

This fixes 26 places where we discard our attempts at treating the data
safely by doing:

  const char *p =3D str;
  long l;

  l =3D strtol(p, (char **)&ptr, 10);

It also adds 5 places where we do:

  char *p =3D str;
  while (p && *p) {
=09  long l =3D strtol(p, (const char ** const)&p, 10);
=09  ...
=09  /* more calls that need p not to be pointer-to-const */
  }

While moderately distasteful, this is a better problem to have.

With one minor exception, I have tested that all of this compiles
without relevant warnings or errors, and that /much/ of it behaves
correctly, with gcc 9 using 'gcc -W -Wall -Wextra'.  The one exception
is the changes in grub-core/osdep/aros/hostdisk.c , which I have no idea
how to build.

Because the C standard defined type-qualifiers in a way that can be
confusing, in the past there's been a slow but fairly regular stream of
churn within our patches, which add and remove the const qualifier in many
of the users of these functions.  This change should help avoid that in
the future, and in order to help ensure this, I've added an explanation
in misc.h so that when someone does get a compiler warning about a type
error, they have the fix at hand.

The reason we don't have "const" in these calls in the standard is
purely anachronistic: C78 (de facto) did not have type qualifiers in the
syntax, and the "const" type qualifier was added for C89 (I think; it
may have been later).  strtol() appears to date from 4.3BSD in 1986,
which means it could not be added to those functions in the standard
without breaking compatibility, which is usually avoided.

The syntax chosen for type qualifiers is what has led to the churn
regarding usage of const, and is especially confusing on string
functions due to the lack of a string type.  Quoting from C99, the
syntax is:

 declarator:
  pointer[opt] direct-declarator
 direct-declarator:
  identifier
  ( declarator )
  direct-declarator [ type-qualifier-list[opt] assignment-expression[opt] ]
  ...
  direct-declarator [ type-qualifier-list[opt] * ]
  ...
 pointer:
  * type-qualifier-list[opt]
  * type-qualifier-list[opt] pointer
 type-qualifier-list:
  type-qualifier
  type-qualifier-list type-qualifier
 ...
 type-qualifier:
  const
  restrict
  volatile

So the examples go like:

const char foo;=09=09=09// immutable object
const char *foo;=09=09// mutable pointer to object
char * const foo;=09=09// immutable pointer to mutable object
const char * const foo;=09=09// immutable pointer to immutable object
const char const * const foo; =09// XXX extra const keyword in the middle
const char * const * const foo; // immutable pointer to immutable
=09=09=09=09//   pointer to immutable object
const char ** const foo;=09// immutable pointer to mutable pointer
=09=09=09=09//   to immutable object

Making const left-associative for * and right-associative for everything
else may not have been the best choice ever, but here we are, and the
inevitable result is people using trying to use const (as they should!),
putting it at the wrong place, fighting with the compiler for a bit, and
then either removing it or typecasting something in a bad way.  I won't
go into describing restrict, but its syntax has exactly the same issue
as with const.

Anyway, the last example above actually represents the *behavior* that's
required of strtol()-like functions, so that's our choice for the "end"
pointer.

Signed-off-by: Peter Jones <pjones@redhat.com>
---
 grub-core/commands/date.c                 |  3 ++-
 grub-core/commands/i386/cmostest.c        |  2 +-
 grub-core/commands/i386/pc/play.c         |  2 +-
 grub-core/commands/i386/rdmsr.c           |  2 +-
 grub-core/commands/i386/wrmsr.c           |  2 +-
 grub-core/commands/password_pbkdf2.c      |  2 +-
 grub-core/commands/pcidump.c              | 13 ++++++------
 grub-core/commands/regexp.c               |  2 +-
 grub-core/commands/setpci.c               | 21 ++++++++++----------
 grub-core/commands/test.c                 |  2 +-
 grub-core/commands/videoinfo.c            |  2 +-
 grub-core/disk/diskfilter.c               |  3 ++-
 grub-core/disk/lvm.c                      |  9 +++++----
 grub-core/efiemu/pnvram.c                 |  5 +++--
 grub-core/gfxmenu/gui_circular_progress.c |  2 +-
 grub-core/gfxmenu/theme_loader.c          |  2 +-
 grub-core/kern/fs.c                       |  2 +-
 grub-core/kern/misc.c                     | 10 ++++++----
 grub-core/kern/partition.c                |  2 +-
 grub-core/lib/arg.c                       |  2 +-
 grub-core/lib/json/json.c                 |  4 ++--
 grub-core/lib/legacy_parse.c              |  2 +-
 grub-core/lib/syslinux_parse.c            |  6 +++---
 grub-core/loader/i386/bsd.c               |  6 +++---
 grub-core/loader/i386/linux.c             |  2 +-
 grub-core/loader/i386/pc/linux.c          |  2 +-
 grub-core/loader/i386/xen_fileXX.c        |  2 +-
 grub-core/mmap/mmap.c                     |  4 ++--
 grub-core/net/http.c                      |  4 ++--
 grub-core/net/net.c                       |  8 ++++----
 grub-core/normal/menu.c                   |  3 +--
 grub-core/osdep/aros/hostdisk.c           |  2 +-
 grub-core/osdep/devmapper/hostdisk.c      |  2 +-
 grub-core/script/execute.c                |  6 +++---
 grub-core/term/serial.c                   |  2 +-
 grub-core/term/terminfo.c                 |  2 +-
 grub-core/tests/strtoull_test.c           |  2 +-
 include/grub/misc.h                       | 24 ++++++++++++++++++++---
 util/grub-fstest.c                        |  2 +-
 39 files changed, 98 insertions(+), 77 deletions(-)

diff --git a/grub-core/commands/date.c b/grub-core/commands/date.c
index 8e1f41f141b..5cb4fafd454 100644
--- a/grub-core/commands/date.c
+++ b/grub-core/commands/date.c
@@ -59,7 +59,8 @@ grub_cmd_date (grub_command_t cmd __attribute__ ((unused)=
),
=20
   for (; argc; argc--, args++)
     {
-      char *p, c;
+      const char *p;
+      char c;
       int m1, ofs, n, cur_mask;
=20
       p =3D args[0];
diff --git a/grub-core/commands/i386/cmostest.c b/grub-core/commands/i386/c=
mostest.c
index c839b704dc5..9f6b56a2f0c 100644
--- a/grub-core/commands/i386/cmostest.c
+++ b/grub-core/commands/i386/cmostest.c
@@ -27,7 +27,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 static grub_err_t
 parse_args (int argc, char *argv[], int *byte, int *bit)
 {
-  char *rest;
+  const char *rest;
=20
   if (argc !=3D 1)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "address required");
diff --git a/grub-core/commands/i386/pc/play.c b/grub-core/commands/i386/pc=
/play.c
index c8181310515..a980e46883c 100644
--- a/grub-core/commands/i386/pc/play.c
+++ b/grub-core/commands/i386/pc/play.c
@@ -132,7 +132,7 @@ grub_cmd_play (grub_command_t cmd __attribute__ ((unuse=
d)),
     }
   else
     {
-      char *end;
+      const char *end;
       unsigned tempo;
       struct note note;
       int i;
diff --git a/grub-core/commands/i386/rdmsr.c b/grub-core/commands/i386/rdms=
r.c
index 15b9adfca67..46c4346da1b 100644
--- a/grub-core/commands/i386/rdmsr.c
+++ b/grub-core/commands/i386/rdmsr.c
@@ -44,7 +44,7 @@ grub_cmd_msr_read (grub_extcmd_context_t ctxt, int argc, =
char **argv)
 {
   grub_uint32_t manufacturer[3], max_cpuid, a, b, c, features, addr;
   grub_uint64_t value;
-  char *ptr;
+  const char *ptr;
   char buf[sizeof("1122334455667788")];
=20
   /*
diff --git a/grub-core/commands/i386/wrmsr.c b/grub-core/commands/i386/wrms=
r.c
index 9c5e510eb44..fa76f5aed11 100644
--- a/grub-core/commands/i386/wrmsr.c
+++ b/grub-core/commands/i386/wrmsr.c
@@ -37,7 +37,7 @@ grub_cmd_msr_write (grub_command_t cmd __attribute__ ((un=
used)), int argc, char
 {
   grub_uint32_t manufacturer[3], max_cpuid, a, b, c, features, addr;
   grub_uint64_t value;
-  char *ptr;
+  const char *ptr;
=20
   /*
    * The CPUID instruction should be used to determine whether MSRs
diff --git a/grub-core/commands/password_pbkdf2.c b/grub-core/commands/pass=
word_pbkdf2.c
index da636e6217a..ab845d25eb3 100644
--- a/grub-core/commands/password_pbkdf2.c
+++ b/grub-core/commands/password_pbkdf2.c
@@ -86,7 +86,7 @@ grub_cmd_password (grub_command_t cmd __attribute__ ((unu=
sed)),
 =09=09   int argc, char **args)
 {
   grub_err_t err;
-  char *ptr, *ptr2;
+  const char *ptr, *ptr2;
   grub_uint8_t *ptro;
   struct pbkdf2_password *pass;
=20
diff --git a/grub-core/commands/pcidump.c b/grub-core/commands/pcidump.c
index f99ad4a216f..f72628fce2d 100644
--- a/grub-core/commands/pcidump.c
+++ b/grub-core/commands/pcidump.c
@@ -95,7 +95,7 @@ grub_cmd_pcidump (grub_extcmd_context_t ctxt,
   if (ctxt->state[0].set)
     {
       ptr =3D ctxt->state[0].arg;
-      ctx.pciid_check_value |=3D (grub_strtoul (ptr, (char **) &ptr, 16) &=
 0xffff);
+      ctx.pciid_check_value |=3D (grub_strtoul (ptr, &ptr, 16) & 0xffff);
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -108,8 +108,7 @@ grub_cmd_pcidump (grub_extcmd_context_t ctxt,
       if (*ptr !=3D ':')
 =09return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("missing `%c' symbol"), ':=
');
       ptr++;
-      ctx.pciid_check_value |=3D (grub_strtoul (ptr, (char **) &ptr, 16) &=
 0xffff)
-=09<< 16;
+      ctx.pciid_check_value |=3D (grub_strtoul (ptr, &ptr, 16) & 0xffff) <=
< 16;
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09grub_errno =3D GRUB_ERR_NONE;
       else
@@ -121,10 +120,10 @@ grub_cmd_pcidump (grub_extcmd_context_t ctxt,
   if (ctxt->state[1].set)
     {
       const char *optr;
-     =20
+
       ptr =3D ctxt->state[1].arg;
       optr =3D ptr;
-      ctx.bus =3D grub_strtoul (ptr, (char **) &ptr, 16);
+      ctx.bus =3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -138,7 +137,7 @@ grub_cmd_pcidump (grub_extcmd_context_t ctxt,
 =09return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("missing `%c' symbol"), ':=
');
       ptr++;
       optr =3D ptr;
-      ctx.device =3D grub_strtoul (ptr, (char **) &ptr, 16);
+      ctx.device =3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -149,7 +148,7 @@ grub_cmd_pcidump (grub_extcmd_context_t ctxt,
       if (*ptr =3D=3D '.')
 =09{
 =09  ptr++;
-=09  ctx.function =3D grub_strtoul (ptr, (char **) &ptr, 16);
+=09  ctx.function =3D grub_strtoul (ptr, &ptr, 16);
 =09  if (grub_errno)
 =09    return grub_errno;
 =09  ctx.check_function =3D 1;
diff --git a/grub-core/commands/regexp.c b/grub-core/commands/regexp.c
index f00b184c81e..7c5c72fe460 100644
--- a/grub-core/commands/regexp.c
+++ b/grub-core/commands/regexp.c
@@ -64,7 +64,7 @@ set_matches (char **varnames, char *str, grub_size_t nmat=
ches,
 {
   int i;
   char *p;
-  char *q;
+  const char * q;
   grub_err_t err;
   unsigned long j;
=20
diff --git a/grub-core/commands/setpci.c b/grub-core/commands/setpci.c
index d5bc97d60b2..e966af080a6 100644
--- a/grub-core/commands/setpci.c
+++ b/grub-core/commands/setpci.c
@@ -169,7 +169,7 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc, =
char **argv)
   if (ctxt->state[0].set)
     {
       ptr =3D ctxt->state[0].arg;
-      pciid_check_value |=3D (grub_strtoul (ptr, (char **) &ptr, 16) & 0xf=
fff);
+      pciid_check_value |=3D (grub_strtoul (ptr, &ptr, 16) & 0xffff);
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -182,8 +182,7 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc, =
char **argv)
       if (*ptr !=3D ':')
 =09return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("missing `%c' symbol"), ':=
');
       ptr++;
-      pciid_check_value |=3D (grub_strtoul (ptr, (char **) &ptr, 16) & 0xf=
fff)
-=09<< 16;
+      pciid_check_value |=3D (grub_strtoul (ptr, &ptr, 16) & 0xffff) << 16=
;
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09grub_errno =3D GRUB_ERR_NONE;
       else
@@ -197,10 +196,10 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc=
, char **argv)
   if (ctxt->state[1].set)
     {
       const char *optr;
-     =20
+
       ptr =3D ctxt->state[1].arg;
       optr =3D ptr;
-      bus =3D grub_strtoul (ptr, (char **) &ptr, 16);
+      bus =3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -214,7 +213,7 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc, =
char **argv)
 =09return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("missing `%c' symbol"), ':=
');
       ptr++;
       optr =3D ptr;
-      device =3D grub_strtoul (ptr, (char **) &ptr, 16);
+      device =3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -225,7 +224,7 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc, =
char **argv)
       if (*ptr =3D=3D '.')
 =09{
 =09  ptr++;
-=09  function =3D grub_strtoul (ptr, (char **) &ptr, 16);
+=09  function =3D grub_strtoul (ptr, &ptr, 16);
 =09  if (grub_errno)
 =09    return grub_errno;
 =09  check_function =3D 1;
@@ -253,7 +252,7 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc, =
char **argv)
   if (i =3D=3D ARRAY_SIZE (pci_registers))
     {
       regsize =3D 0;
-      regaddr =3D grub_strtoul (ptr, (char **) &ptr, 16);
+      regaddr =3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno)
 =09return grub_error (GRUB_ERR_BAD_ARGUMENT, "unknown register");
     }
@@ -270,7 +269,7 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc, =
char **argv)
   if (*ptr =3D=3D '+')
     {
       ptr++;
-      regaddr +=3D grub_strtoul (ptr, (char **) &ptr, 16);
+      regaddr +=3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno)
 =09return grub_errno;
     }
@@ -302,14 +301,14 @@ grub_cmd_setpci (grub_extcmd_context_t ctxt, int argc=
, char **argv)
   if (*ptr =3D=3D '=3D')
     {
       ptr++;
-      regwrite =3D grub_strtoul (ptr, (char **) &ptr, 16);
+      regwrite =3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno)
 =09return grub_errno;
       write_mask =3D 0xffffffff;
       if (*ptr =3D=3D ':')
 =09{
 =09  ptr++;
-=09  write_mask =3D grub_strtoul (ptr, (char **) &ptr, 16);
+=09  write_mask =3D grub_strtoul (ptr, &ptr, 16);
 =09  if (grub_errno)
 =09    return grub_errno;
 =09  write_mask =3D 0xffffffff;
diff --git a/grub-core/commands/test.c b/grub-core/commands/test.c
index 4e929e0452e..62d3fb3988f 100644
--- a/grub-core/commands/test.c
+++ b/grub-core/commands/test.c
@@ -31,7 +31,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
=20
 /* A simple implementation for signed numbers. */
 static int
-grub_strtosl (char *arg, char **end, int base)
+grub_strtosl (char *arg, const char ** const end, int base)
 {
   if (arg[0] =3D=3D '-')
     return -grub_strtoul (arg + 1, end, base);
diff --git a/grub-core/commands/videoinfo.c b/grub-core/commands/videoinfo.=
c
index 4be8107d553..016a4d81835 100644
--- a/grub-core/commands/videoinfo.c
+++ b/grub-core/commands/videoinfo.c
@@ -136,7 +136,7 @@ grub_cmd_videoinfo (grub_command_t cmd __attribute__ ((=
unused)),
   ctx.height =3D ctx.width =3D ctx.depth =3D 0;
   if (argc)
     {
-      char *ptr;
+      const char *ptr;
       ptr =3D args[0];
       ctx.width =3D grub_strtoul (ptr, &ptr, 0);
       if (grub_errno)
diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
index c3b578acf25..67bf37a9c3c 100644
--- a/grub-core/disk/diskfilter.c
+++ b/grub-core/disk/diskfilter.c
@@ -969,7 +969,8 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg =
*vg)
 =09    for (p =3D vgp->lvs; p; p =3D p->next)
 =09      {
 =09=09int cur_num;
-=09=09char *num, *end;
+=09=09char *num;
+=09=09const char *end;
 =09=09if (!p->fullname)
 =09=09  continue;
 =09=09if (grub_strncmp (p->fullname, lv->fullname, len) !=3D 0)
diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 7b265c780c3..0cbd0dd1629 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -38,7 +38,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
    at the number.  In case STR is not found, *P will be NULL and the
    return value will be 0.  */
 static grub_uint64_t
-grub_lvm_getvalue (char **p, const char *str)
+grub_lvm_getvalue (const char ** const p, const char *str)
 {
   *p =3D grub_strstr (*p, str);
   if (! *p)
@@ -63,12 +63,12 @@ grub_lvm_checkvalue (char **p, char *str, char *tmpl)
 #endif
=20
 static int
-grub_lvm_check_flag (char *p, const char *str, const char *flag)
+grub_lvm_check_flag (const char *p, const char *str, const char *flag)
 {
   grub_size_t len_str =3D grub_strlen (str), len_flag =3D grub_strlen (fla=
g);
   while (1)
     {
-      char *q;
+      const char *q;
       p =3D grub_strstr (p, str);
       if (! p)
 =09return 0;
@@ -105,7 +105,8 @@ grub_lvm_detect (grub_disk_t disk,
   char buf[GRUB_LVM_LABEL_SIZE];
   char vg_id[GRUB_LVM_ID_STRLEN+1];
   char pv_id[GRUB_LVM_ID_STRLEN+1];
-  char *metadatabuf, *p, *q, *vgname;
+  char *metadatabuf, *vgname;
+  const char *p, *q;
   struct grub_lvm_label_header *lh =3D (struct grub_lvm_label_header *) bu=
f;
   struct grub_lvm_pv_header *pvh;
   struct grub_lvm_disk_locn *dlocn;
diff --git a/grub-core/efiemu/pnvram.c b/grub-core/efiemu/pnvram.c
index c5c3d4bd3d5..dd42bc69116 100644
--- a/grub-core/efiemu/pnvram.c
+++ b/grub-core/efiemu/pnvram.c
@@ -39,7 +39,7 @@ static grub_size_t nvramsize;
=20
 /* Parse signed value */
 static int
-grub_strtosl (const char *arg, char **end, int base)
+grub_strtosl (const char *arg, const char ** const end, int base)
 {
   if (arg[0] =3D=3D '-')
     return -grub_strtoul (arg + 1, end, base);
@@ -120,7 +120,8 @@ nvram_set (void * data __attribute__ ((unused)))
   grub_memset (nvram, 0, nvramsize);
   FOR_SORTED_ENV (var)
   {
-    char *guid, *attr, *name, *varname;
+    const char *guid;
+    char *attr, *name, *varname;
     struct efi_variable *efivar;
     int len =3D 0;
     int i;
diff --git a/grub-core/gfxmenu/gui_circular_progress.c b/grub-core/gfxmenu/=
gui_circular_progress.c
index 354dd7b73ee..7578bfbec92 100644
--- a/grub-core/gfxmenu/gui_circular_progress.c
+++ b/grub-core/gfxmenu/gui_circular_progress.c
@@ -230,7 +230,7 @@ circprog_set_state (void *vself, int visible, int start=
,
 static int
 parse_angle (const char *value)
 {
-  char *ptr;
+  const char *ptr;
   int angle;
=20
   angle =3D grub_strtol (value, &ptr, 10);
diff --git a/grub-core/gfxmenu/theme_loader.c b/grub-core/gfxmenu/theme_loa=
der.c
index d6829bb5e90..eae83086bcc 100644
--- a/grub-core/gfxmenu/theme_loader.c
+++ b/grub-core/gfxmenu/theme_loader.c
@@ -484,7 +484,7 @@ parse_proportional_spec (const char *value, signed *abs=
, grub_fixed_signed_t *pr
 =09  ptr++;
 =09}
=20
-      num =3D grub_strtoul (ptr, (char **) &ptr, 0);
+      num =3D grub_strtoul (ptr, &ptr, 0);
       if (grub_errno)
 =09return grub_errno;
       if (sig)
diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
index 2b85f4950bd..88d39360da0 100644
--- a/grub-core/kern/fs.c
+++ b/grub-core/kern/fs.c
@@ -134,7 +134,7 @@ struct grub_fs_block
 static grub_err_t
 grub_fs_blocklist_open (grub_file_t file, const char *name)
 {
-  char *p =3D (char *) name;
+  const char *p =3D name;
   unsigned num =3D 0;
   unsigned i;
   grub_disk_t disk =3D file->device->disk;
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 76e7fb22872..b714c97b90f 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -340,7 +340,8 @@ grub_isspace (int c)
 }
=20
 unsigned long
-grub_strtoul (const char *str, char **end, int base)
+grub_strtoul (const char * restrict str, const char ** const restrict end,
+=09      int base)
 {
   unsigned long long num;
=20
@@ -357,7 +358,8 @@ grub_strtoul (const char *str, char **end, int base)
 }
=20
 unsigned long long
-grub_strtoull (const char *str, char **end, int base)
+grub_strtoull (const char * restrict str, const char ** const restrict end=
,
+=09       int base)
 {
   unsigned long long num =3D 0;
   int found =3D 0;
@@ -855,14 +857,14 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, =
const char *fmt0,
 =09{
 =09  if (fmt[0] =3D=3D '0')
 =09    zerofill =3D '0';
-=09  format1 =3D grub_strtoul (fmt, (char **) &fmt, 10);
+=09  format1 =3D grub_strtoul (fmt, &fmt, 10);
 =09}
=20
       if (*fmt =3D=3D '.')
 =09fmt++;
=20
       if (grub_isdigit (*fmt))
-=09format2 =3D grub_strtoul (fmt, (char **) &fmt, 10);
+=09format2 =3D grub_strtoul (fmt, &fmt, 10);
=20
       if (*fmt =3D=3D '$')
 =09{
diff --git a/grub-core/kern/partition.c b/grub-core/kern/partition.c
index e499147cbcb..2c401b866c4 100644
--- a/grub-core/kern/partition.c
+++ b/grub-core/kern/partition.c
@@ -126,7 +126,7 @@ grub_partition_probe (struct grub_disk *disk, const cha=
r *str)
       while (*ptr && grub_isalpha (*ptr))
 =09ptr++;
       partname_end =3D ptr;=20
-      num =3D grub_strtoul (ptr, (char **) &ptr, 0) - 1;
+      num =3D grub_strtoul (ptr, &ptr, 0) - 1;
=20
       curpart =3D 0;
       /* Use the first partition map type found.  */
diff --git a/grub-core/lib/arg.c b/grub-core/lib/arg.c
index fd7744a6ff6..ccc185017ee 100644
--- a/grub-core/lib/arg.c
+++ b/grub-core/lib/arg.c
@@ -375,7 +375,7 @@ grub_arg_parse (grub_extcmd_t cmd, int argc, char **arg=
v,
=20
 =09    case ARG_TYPE_INT:
 =09      {
-=09=09char *tail;
+=09=09const char * tail;
=20
 =09=09grub_strtoull (option, &tail, 0);
 =09=09if (tail =3D=3D 0 || tail =3D=3D option || *tail !=3D '\0' || grub_e=
rrno)
diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
index 412f26f17f0..15c0d99491c 100644
--- a/grub-core/lib/json/json.c
+++ b/grub-core/lib/json/json.c
@@ -227,7 +227,7 @@ grub_json_getuint64 (grub_uint64_t *out, const grub_jso=
n_t *parent, const char *
 {
   grub_json_type_t type;
   const char *value;
-  char *end;
+  const char *end;
   grub_err_t ret;
=20
   ret =3D get_value (&type, &value, parent, key);
@@ -249,7 +249,7 @@ grub_json_getint64 (grub_int64_t *out, const grub_json_=
t *parent, const char *ke
 {
   grub_json_type_t type;
   const char *value;
-  char *end;
+  const char *end;
   grub_err_t ret;
=20
   ret =3D get_value (&type, &value, parent, key);
diff --git a/grub-core/lib/legacy_parse.c b/grub-core/lib/legacy_parse.c
index ef56150ac77..05719ab2ccb 100644
--- a/grub-core/lib/legacy_parse.c
+++ b/grub-core/lib/legacy_parse.c
@@ -418,7 +418,7 @@ adjust_file (const char *in, grub_size_t len)
     }
   if (*comma !=3D ',')
     return grub_legacy_escape (in, len);
-  part =3D grub_strtoull (comma + 1, (char **) &rest, 0);
+  part =3D grub_strtoull (comma + 1, &rest, 0);
   if (rest[0] =3D=3D ',' && rest[1] >=3D 'a' && rest[1] <=3D 'z')
     {
       subpart =3D rest[1] - 'a';
diff --git a/grub-core/lib/syslinux_parse.c b/grub-core/lib/syslinux_parse.=
c
index 4afa99279a2..de9fda06f52 100644
--- a/grub-core/lib/syslinux_parse.c
+++ b/grub-core/lib/syslinux_parse.c
@@ -1062,7 +1062,7 @@ write_entry (struct output_buffer *outbuf,
 =09=09if (ptr[0] =3D=3D 'h' && ptr[1] =3D=3D 'd')
 =09=09  {
 =09=09    is_fd =3D 0;
-=09=09    devn =3D grub_strtoul (ptr + 2, &ptr, 0);
+=09=09    devn =3D grub_strtoul (ptr + 2, (const char **)&ptr, 0);
 =09=09    continue;
 =09=09  }
 =09=09if (grub_strncasecmp (ptr, "file=3D", 5) =3D=3D 0)
@@ -1086,12 +1086,12 @@ write_entry (struct output_buffer *outbuf,
 =09=09if (ptr[0] =3D=3D 'f' && ptr[1] =3D=3D 'd')
 =09=09  {
 =09=09    is_fd =3D 1;
-=09=09    devn =3D grub_strtoul (ptr + 2, &ptr, 0);
+=09=09    devn =3D grub_strtoul (ptr + 2, (const char **)&ptr, 0);
 =09=09    continue;
 =09=09  }
 =09=09if (grub_isdigit (ptr[0]))
 =09=09  {
-=09=09    part =3D grub_strtoul (ptr, &ptr, 0);
+=09=09    part =3D grub_strtoul (ptr, (const char **)&ptr, 0);
 =09=09    continue;
 =09=09  }
 =09=09/* FIXME: isolinux, ntldr, cmldr, *dos, seg, hide
diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
index 3730ed38247..eb82391dbea 100644
--- a/grub-core/loader/i386/bsd.c
+++ b/grub-core/loader/i386/bsd.c
@@ -1615,7 +1615,7 @@ grub_cmd_openbsd (grub_extcmd_context_t ctxt, int arg=
c, char *argv[])
 =09return grub_error (GRUB_ERR_BAD_ARGUMENT,
 =09=09=09   "unknown disk type name");
=20
-      unit =3D grub_strtoul (arg, (char **) &arg, 10);
+      unit =3D grub_strtoul (arg, &arg, 10);
       if (! (arg && *arg >=3D 'a' && *arg <=3D 'z'))
 =09return grub_error (GRUB_ERR_BAD_ARGUMENT,
 =09=09=09   "only device specifications of form "
@@ -1633,7 +1633,7 @@ grub_cmd_openbsd (grub_extcmd_context_t ctxt, int arg=
c, char *argv[])
   if (ctxt->state[OPENBSD_SERIAL_ARG].set)
     {
       struct grub_openbsd_bootarg_console serial;
-      char *ptr;
+      const char *ptr;
       unsigned port =3D 0;
       unsigned speed =3D 9600;
=20
@@ -1735,7 +1735,7 @@ grub_cmd_netbsd (grub_extcmd_context_t ctxt, int argc=
, char *argv[])
       if (ctxt->state[NETBSD_SERIAL_ARG].set)
 =09{
 =09  struct grub_netbsd_btinfo_serial serial;
-=09  char *ptr;
+=09  const char *ptr;
=20
 =09  grub_memset (&serial, 0, sizeof (serial));
 =09  grub_strcpy (serial.devname, "com");
diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
index ee95cd374b7..ac1fae72e3b 100644
--- a/grub-core/loader/i386/linux.c
+++ b/grub-core/loader/i386/linux.c
@@ -944,7 +944,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unus=
ed)),
 #endif /* GRUB_MACHINE_PCBIOS */
     if (grub_memcmp (argv[i], "mem=3D", 4) =3D=3D 0)
       {
-=09char *val =3D argv[i] + 4;
+=09const char *val =3D argv[i] + 4;
=20
 =09linux_mem_size =3D grub_strtoul (val, &val, 0);
=20
diff --git a/grub-core/loader/i386/pc/linux.c b/grub-core/loader/i386/pc/li=
nux.c
index 47ea2945e4f..f56af7c501f 100644
--- a/grub-core/loader/i386/pc/linux.c
+++ b/grub-core/loader/i386/pc/linux.c
@@ -259,7 +259,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unus=
ed)),
       }
     else if (grub_memcmp (argv[i], "mem=3D", 4) =3D=3D 0)
       {
-=09char *val =3D argv[i] + 4;
+=09const char *val =3D argv[i] + 4;
=20
 =09linux_mem_size =3D grub_strtoul (val, &val, 0);
=20
diff --git a/grub-core/loader/i386/xen_fileXX.c b/grub-core/loader/i386/xen=
_fileXX.c
index 6329ec01038..27afcaacbce 100644
--- a/grub-core/loader/i386/xen_fileXX.c
+++ b/grub-core/loader/i386/xen_fileXX.c
@@ -25,7 +25,7 @@ parse_xen_guest (grub_elf_t elf, struct grub_xen_file_inf=
o *xi,
 =09=09 grub_off_t off, grub_size_t sz)
 {
   char *buf;
-  char *ptr;
+  const char *ptr;
   int has_paddr =3D 0;
=20
   grub_errno =3D GRUB_ERR_NONE;
diff --git a/grub-core/mmap/mmap.c b/grub-core/mmap/mmap.c
index 6a31cbae325..b569cb23b5a 100644
--- a/grub-core/mmap/mmap.c
+++ b/grub-core/mmap/mmap.c
@@ -423,7 +423,7 @@ static grub_err_t
 grub_cmd_badram (grub_command_t cmd __attribute__ ((unused)),
 =09=09 int argc, char **args)
 {
-  char * str;
+  const char *str;
   struct badram_entry entry;
=20
   if (argc !=3D 1)
@@ -465,7 +465,7 @@ static grub_uint64_t
 parsemem (const char *str)
 {
   grub_uint64_t ret;
-  char *ptr;
+  const char *ptr;
=20
   ret =3D grub_strtoul (str, &ptr, 0);
=20
diff --git a/grub-core/net/http.c b/grub-core/net/http.c
index ec3647f9a0c..b616cf40b1e 100644
--- a/grub-core/net/http.c
+++ b/grub-core/net/http.c
@@ -107,7 +107,7 @@ parse_line (grub_file_t file, http_data_t data, char *p=
tr, grub_size_t len)
 =09  return GRUB_ERR_NONE;
 =09}
       ptr +=3D sizeof ("HTTP/1.1 ") - 1;
-      code =3D grub_strtoul (ptr, &ptr, 10);
+      code =3D grub_strtoul (ptr, (const char **)&ptr, 10);
       if (grub_errno)
 =09return grub_errno;
       switch (code)
@@ -134,7 +134,7 @@ parse_line (grub_file_t file, http_data_t data, char *p=
tr, grub_size_t len)
       =3D=3D 0 && !data->size_recv)
     {
       ptr +=3D sizeof ("Content-Length: ") - 1;
-      file->size =3D grub_strtoull (ptr, &ptr, 10);
+      file->size =3D grub_strtoull (ptr, (const char **)&ptr, 10);
       data->size_recv =3D 1;
       return GRUB_ERR_NONE;
     }
diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index f82ac15b4ec..c42f0f4f71d 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -406,7 +406,7 @@ parse_ip (const char *val, grub_uint32_t *ip, const cha=
r **rest)
   for (i =3D 0; i < 4; i++)
     {
       unsigned long t;
-      t =3D grub_strtoul (ptr, (char **) &ptr, 0);
+      t =3D grub_strtoul (ptr, &ptr, 0);
       if (grub_errno)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -453,7 +453,7 @@ parse_ip6 (const char *val, grub_uint64_t *ip, const ch=
ar **rest)
 =09  ptr++;
 =09  continue;
 =09}
-      t =3D grub_strtoul (ptr, (char **) &ptr, 16);
+      t =3D grub_strtoul (ptr, &ptr, 16);
       if (grub_errno)
 =09{
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -563,7 +563,7 @@ grub_net_resolve_net_address (const char *name,
       addr->type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
       if (*rest =3D=3D '/')
 =09{
-=09  addr->ipv4.masksize =3D grub_strtoul (rest + 1, (char **) &rest, 0);
+=09  addr->ipv4.masksize =3D grub_strtoul (rest + 1, &rest, 0);
 =09  if (!grub_errno && *rest =3D=3D 0)
 =09    return GRUB_ERR_NONE;
 =09  grub_errno =3D GRUB_ERR_NONE;
@@ -579,7 +579,7 @@ grub_net_resolve_net_address (const char *name,
       addr->type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
       if (*rest =3D=3D '/')
 =09{
-=09  addr->ipv6.masksize =3D grub_strtoul (rest + 1, (char **) &rest, 0);
+=09  addr->ipv6.masksize =3D grub_strtoul (rest + 1, &rest, 0);
 =09  if (!grub_errno && *rest =3D=3D 0)
 =09    return GRUB_ERR_NONE;
 =09  grub_errno =3D GRUB_ERR_NONE;
diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
index d5e0c79a70e..da66ad89180 100644
--- a/grub-core/normal/menu.c
+++ b/grub-core/normal/menu.c
@@ -170,8 +170,7 @@ grub_menu_set_timeout (int timeout)
 static int
 get_and_remove_first_entry_number (const char *name)
 {
-  const char *val;
-  char *tail;
+  const char *val, *tail;
   int entry;
=20
   val =3D grub_env_get (name);
diff --git a/grub-core/osdep/aros/hostdisk.c b/grub-core/osdep/aros/hostdis=
k.c
index 2be654ca3bd..3b2c9de2496 100644
--- a/grub-core/osdep/aros/hostdisk.c
+++ b/grub-core/osdep/aros/hostdisk.c
@@ -194,7 +194,7 @@ grub_util_fd_open (const char *dev, int flg)
     p1 =3D dev + strlen (dev);
   else
     {
-      unit =3D grub_strtoul (p1 + 1, (char **) &p2, 16);
+      unit =3D grub_strtoul (p1 + 1, &p2, 16);
       if (p2 && *p2 =3D=3D '/')
 =09flags =3D grub_strtoul (p2 + 1, 0, 16);
     }
diff --git a/grub-core/osdep/devmapper/hostdisk.c b/grub-core/osdep/devmapp=
er/hostdisk.c
index a697bcb4d8d..a8afc0c9408 100644
--- a/grub-core/osdep/devmapper/hostdisk.c
+++ b/grub-core/osdep/devmapper/hostdisk.c
@@ -113,7 +113,7 @@ grub_util_get_dm_node_linear_info (dev_t dev,
   void *next =3D NULL;
   uint64_t length, start;
   char *target, *params;
-  char *ptr;
+  const char *ptr;
   int major =3D 0, minor =3D 0;
   int first =3D 1;
   grub_disk_addr_t partstart =3D 0;
diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index ee299fd0ea6..8cc61ee7d78 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -122,7 +122,7 @@ replace_scope (struct grub_script_scope *new_scope)
 grub_err_t
 grub_script_break (grub_command_t cmd, int argc, char *argv[])
 {
-  char *p =3D 0;
+  const char *p =3D NULL;
   unsigned long count;
=20
   if (argc =3D=3D 0)
@@ -154,7 +154,7 @@ grub_err_t
 grub_script_shift (grub_command_t cmd __attribute__((unused)),
 =09=09   int argc, char *argv[])
 {
-  char *p =3D 0;
+  const char *p =3D NULL;
   unsigned long n =3D 0;
=20
   if (! scope)
@@ -215,7 +215,7 @@ grub_err_t
 grub_script_return (grub_command_t cmd __attribute__((unused)),
 =09=09    int argc, char *argv[])
 {
-  char *p;
+  const char *p =3D NULL;
   unsigned long n;
=20
   if (! scope || argc > 1)
diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
index db80b3ba0fb..f9271b09239 100644
--- a/grub-core/term/serial.c
+++ b/grub-core/term/serial.c
@@ -269,7 +269,7 @@ grub_cmd_serial (grub_extcmd_context_t ctxt, int argc, =
char **args)
=20
   if (state[OPTION_BASE_CLOCK].set)
     {
-      char *ptr;
+      const char *ptr;
       config.base_clock =3D grub_strtoull (state[OPTION_BASE_CLOCK].arg, &=
ptr, 0);
       if (grub_errno)
 =09return grub_errno;
diff --git a/grub-core/term/terminfo.c b/grub-core/term/terminfo.c
index d317efa368d..0e9de7f8fa9 100644
--- a/grub-core/term/terminfo.c
+++ b/grub-core/term/terminfo.c
@@ -737,7 +737,7 @@ grub_cmd_terminfo (grub_extcmd_context_t ctxt, int argc=
, char **args)
=20
   if (state[OPTION_GEOMETRY].set)
     {
-      char *ptr =3D state[OPTION_GEOMETRY].arg;
+      const char *ptr =3D state[OPTION_GEOMETRY].arg;
       w =3D grub_strtoul (ptr, &ptr, 0);
       if (grub_errno)
 =09return grub_errno;
diff --git a/grub-core/tests/strtoull_test.c b/grub-core/tests/strtoull_tes=
t.c
index 7da615ff33e..5488ab26b43 100644
--- a/grub-core/tests/strtoull_test.c
+++ b/grub-core/tests/strtoull_test.c
@@ -25,7 +25,7 @@ static void
 strtoull_testcase (const char *input, int base, unsigned long long expecte=
d,
 =09=09   int num_digits, grub_err_t error)
 {
-  char *output;
+  const char *output;
   unsigned long long value;
   grub_errno =3D 0;
   value =3D grub_strtoull(input, &output, base);
diff --git a/include/grub/misc.h b/include/grub/misc.h
index ee48eb7a726..cd5a8b4ae82 100644
--- a/include/grub/misc.h
+++ b/include/grub/misc.h
@@ -243,11 +243,29 @@ grub_strncasecmp (const char *s1, const char *s2, gru=
b_size_t n)
     - (int) grub_tolower ((grub_uint8_t) *s2);
 }
=20
-unsigned long EXPORT_FUNC(grub_strtoul) (const char *str, char **end, int =
base);
-unsigned long long EXPORT_FUNC(grub_strtoull) (const char *str, char **end=
, int base);
+/*
+ * Note that these differ from the C standard's definitions of strtol,
+ * strtoul(), and strtoull() by the addition of two const qualifiers on th=
e end
+ * pointer, which make the declaration match the *semantic* requirements o=
f
+ * their behavior.  This means that instead of:
+ *
+ *  char *s =3D "1234 abcd";
+ *  char *end;
+ *  unsigned long l;
+ *
+ *  l =3D grub_strtoul(s, &end, 10);
+ *
+ * We must one of:
+ *
+ *  const char *end;
+ *  ... or ...
+ *  l =3D grub_strtoul(s, (const char ** const)&end, 10);
+ */
+unsigned long EXPORT_FUNC(grub_strtoul) (const char * restrict str, const =
char ** const restrict end, int base);
+unsigned long long EXPORT_FUNC(grub_strtoull) (const char * restrict str, =
const char ** const restrict end, int base);
=20
 static inline long
-grub_strtol (const char *str, char **end, int base)
+grub_strtol (const char * restrict str, const char ** const restrict end, =
int base)
 {
   int negative =3D 0;
   unsigned long long magnitude;
diff --git a/util/grub-fstest.c b/util/grub-fstest.c
index f14e02d9727..7f14620cd49 100644
--- a/util/grub-fstest.c
+++ b/util/grub-fstest.c
@@ -538,7 +538,7 @@ void (*argp_program_version_hook) (FILE *, struct argp_=
state *) =3D print_version;
 static error_t=20
 argp_parser (int key, char *arg, struct argp_state *state)
 {
-  char *p;
+  const char *p;
=20
   switch (key)
     {
--=20
2.24.1


