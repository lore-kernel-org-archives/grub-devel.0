Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RxiII-0000Lr-1n
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2012 12:05:26 -0500
Received: from eggs.gnu.org ([140.186.70.92]:32896)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RxiI3-0000AB-3I
	for grub-devel@gnu.org; Wed, 15 Feb 2012 12:05:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RxiHs-0002iw-R1
	for grub-devel@gnu.org; Wed, 15 Feb 2012 12:05:07 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:57584)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RxiHs-0002im-LF
	for grub-devel@gnu.org; Wed, 15 Feb 2012 12:05:00 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 6FF25780; Wed, 15 Feb 2012 12:04:57 -0500 (EST)
Date: Wed, 15 Feb 2012 12:04:57 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120215170457.GU27742@caffeine.csclub.uwaterloo.ca>
References: <20120210191421.GJ27742@caffeine.csclub.uwaterloo.ca>
	<4F356F2C.1000308@gmail.com>
	<20120210202507.GK27742@caffeine.csclub.uwaterloo.ca>
	<4F358041.5090600@gmail.com>
	<20120210204301.GN27742@caffeine.csclub.uwaterloo.ca>
	<20120210231425.GO27742@caffeine.csclub.uwaterloo.ca>
	<4F35AA81.4010706@gmail.com>
	<20120212000258.GP27742@caffeine.csclub.uwaterloo.ca>
	<4F370FA5.3020707@gmail.com>
	<20120213153917.GT27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120213153917.GT27742@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Feb 2012 17:05:24 -0000

On Mon, Feb 13, 2012 at 10:39:17AM -0500, Lennart Sorensen wrote:
> Well that doesn't really seem to be helping.  I just checked out the
> latest tree from bzr and applied this one patch, and I am still getting
> close to 5000 warnings.

Doing this instead does seem to reduce it from 5000 to 1500 warnings:

--- ../grub/include/grub/list.h 2012-02-09 13:54:20.181305000 -0500
+++ include/grub/list.h 2012-02-15 11:40:27.513949443 -0500
@@ -28,7 +28,7 @@
 {
   struct grub_list *next;
   struct grub_list **prev;
-};
+} __attribute__ ((may_alias));
 typedef struct grub_list *grub_list_t;
 
 static inline void
@@ -84,7 +84,7 @@
   struct grub_named_list *next;
   struct grub_named_list **prev;
   char *name;
-};
+} __attribute__ ((may_alias));
 typedef struct grub_named_list *grub_named_list_t;
 
 void * EXPORT_FUNC(grub_named_list_find) (grub_named_list_t head,
@@ -111,7 +111,7 @@
   struct grub_prio_list **prev;
   char *name;
   int prio;
-};
+} __attribute__ ((may_alias));
 typedef struct grub_prio_list *grub_prio_list_t;
 
 void EXPORT_FUNC(grub_prio_list_insert) (grub_prio_list_t *head,

Doing this drops it to 1100 warnings:

--- ../grub/include/grub/list.h 2012-02-09 13:54:20.181305000 -0500
+++ include/grub/list.h 2012-02-15 11:52:30.729949590 -0500
@@ -28,8 +28,8 @@
 {
   struct grub_list *next;
   struct grub_list **prev;
-};
-typedef struct grub_list *grub_list_t;
+} __attribute__ ((may_alias));
+typedef struct grub_list __attribute__ ((may_alias)) *grub_list_t;
 
 static inline void
 grub_list_push (grub_list_t *head, grub_list_t item)
@@ -84,8 +84,8 @@
   struct grub_named_list *next;
   struct grub_named_list **prev;
   char *name;
-};
-typedef struct grub_named_list *grub_named_list_t;
+} __attribute__ ((may_alias));
+typedef struct grub_named_list __attribute__ ((may_alias)) *grub_named_list_t;
 
 void * EXPORT_FUNC(grub_named_list_find) (grub_named_list_t head,
                                          const char *name);
@@ -111,8 +111,8 @@
   struct grub_prio_list **prev;
   char *name;
   int prio;
-};
-typedef struct grub_prio_list *grub_prio_list_t;
+} __attribute__ ((may_alias));
+typedef struct grub_prio_list __attribute__ ((may_alias)) *grub_prio_list_t;
 
 void EXPORT_FUNC(grub_prio_list_insert) (grub_prio_list_t *head,
                                         grub_prio_list_t item);

At that point there doesn't appear to be any more strict aliasing
compliants about list.h.  There are 'imcompatible pointer type warnings
though, as well as a with alising issues in other files.

For example:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=1 -DGRUB_LIBDIR=\"/usr/lib/grub\" -DLOCALEDIR=\"/usr/share/locale\"  -DGRUB_MACHINE_EMU=1 -DGRUB_MACHINE=POWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=1 -DGRUB_FILE=\"util/misc.c\" -I. -I../.. -I. -I../.. -I..
/../include -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib                -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-alig
n -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifi
ers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar
 -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown
-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wne
sted-externs -Wstrict-prototypes -Wpointer-sign  -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-old-style-definition                -c -o util/libgrubkern_a-misc.o `test -f 'util/misc.c' || e
cho '../../'`util/misc.c
In file included from ../../include/grub/term.h:68,
                 from ../../util/misc.c:41:
../../include/grub/list.h: In function 'grub_list_push':
../../include/grub/list.h:37: warning: assignment from incompatible pointer type

happens very frequently.

-- 
Len Sorensen

