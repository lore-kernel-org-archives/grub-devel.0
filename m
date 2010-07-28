Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeFuf-00026u-8O
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 19:19:49 -0400
Received: from [140.186.70.92] (port=46482 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeFuc-00025z-Tn
	for grub-devel@gnu.org; Wed, 28 Jul 2010 19:19:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeFub-000853-P9
	for grub-devel@gnu.org; Wed, 28 Jul 2010 19:19:46 -0400
Received: from solo.fdn.fr ([80.67.169.19]:52338)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeFub-00084w-Ek
	for grub-devel@gnu.org; Wed, 28 Jul 2010 19:19:45 -0400
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id 4A6BB254233;
	Thu, 29 Jul 2010 01:19:43 +0200 (CEST)
Received: from samy by const.ipv6 with local (Exim 4.72)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1OeFuY-0005hq-5o; Thu, 29 Jul 2010 01:19:42 +0200
Date: Thu, 29 Jul 2010 01:19:42 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: "Informal discussion between users and developers of BRLTTY."
	<brltty@mielke.cc>, 
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20100728231942.GO5863@const.famille.thibault.fr>
Mail-Followup-To: "Informal discussion between users and developers of
	BRLTTY." <brltty@mielke.cc>, 
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
References: <4C4774BF.9060009@gmail.com> <87iq3zqqkl.fsf@x4.delysid.org>
	<20100728205820.GC5863@const.famille.thibault.fr>
	<20100728221206.GI5863@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="WYTEVAkct0FjGQmd"
Content-Disposition: inline
In-Reply-To: <20100728221206.GI5863@const.famille.thibault.fr>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: [RFC] GRUB2 and braille support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 23:19:48 -0000


--WYTEVAkct0FjGQmd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Another option of course is to just embed the whole brltty code, and
just adding a grub screen driver.  That'd be much more demanding in
terms of libc functions (see attached rough list on Linux), as well as
some refactoring of the brltty main loop to make it live along the grub
main loop.

Samuel

--WYTEVAkct0FjGQmd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=list

                 U __ctype_b_loc@@GLIBC_2.3
                 U __cxa_atexit@@GLIBC_2.2.5
                 U __errno_location@@GLIBC_2.2.5
                 U __fxstat@@GLIBC_2.2.5
                 U __libc_start_main@@GLIBC_2.2.5
                 U __lxstat@@GLIBC_2.2.5
                 U __xmknod@@GLIBC_2.2.5
                 U __xstat@@GLIBC_2.2.5
                 U _exit@@GLIBC_2.2.5
                 U access@@GLIBC_2.2.5
                 U bind@@GLIBC_2.2.5
                 U bsearch@@GLIBC_2.2.5
                 U calloc@@GLIBC_2.2.5
                 U cfsetispeed@@GLIBC_2.2.5
                 U cfsetospeed@@GLIBC_2.2.5
                 U chdir@@GLIBC_2.2.5
                 U chmod@@GLIBC_2.2.5
                 U clearerr@@GLIBC_2.2.5
                 U close@@GLIBC_2.2.5
                 U closedir@@GLIBC_2.2.5
                 U closelog@@GLIBC_2.2.5
                 U exit@@GLIBC_2.2.5
                 U fchdir@@GLIBC_2.2.5
                 U fclose@@GLIBC_2.2.5
                 U fcntl@@GLIBC_2.2.5
                 U fdopen@@GLIBC_2.2.5
                 U feof@@GLIBC_2.2.5
                 U ferror@@GLIBC_2.2.5
                 U fflush@@GLIBC_2.2.5
                 U fgets@@GLIBC_2.2.5
                 U fileno@@GLIBC_2.2.5
                 U fopen@@GLIBC_2.2.5
                 U fprintf@@GLIBC_2.2.5
                 U fputc@@GLIBC_2.2.5
                 U fputs@@GLIBC_2.2.5
                 U fread@@GLIBC_2.2.5
                 U free@@GLIBC_2.2.5
                 U freopen@@GLIBC_2.2.5
                 U ftruncate@@GLIBC_2.2.5
                 U fwrite@@GLIBC_2.2.5
                 U getcwd@@GLIBC_2.2.5
                 U getenv@@GLIBC_2.2.5
                 U getopt_long@@GLIBC_2.2.5
                 U getpid@@GLIBC_2.2.5
                 U gettext@@GLIBC_2.2.5
                 U gettimeofday@@GLIBC_2.2.5
                 U glob@@GLIBC_2.2.5
                 U globfree@@GLIBC_2.2.5
                 U gnu_dev_makedev@@GLIBC_2.3.3
                 U iconv@@GLIBC_2.2.5
                 U iconv_close@@GLIBC_2.2.5
                 U iconv_open@@GLIBC_2.2.5
                 U ioctl@@GLIBC_2.2.5
                 U ioperm@@GLIBC_2.2.5
                 U isatty@@GLIBC_2.2.5
                 U iswalpha@@GLIBC_2.2.5
                 U iswcntrl@@GLIBC_2.2.5
                 U iswdigit@@GLIBC_2.2.5
                 U iswlower@@GLIBC_2.2.5
                 U iswpunct@@GLIBC_2.2.5
                 U iswspace@@GLIBC_2.2.5
                 U iswupper@@GLIBC_2.2.5
                 U kill@@GLIBC_2.2.5
                 U localtime@@GLIBC_2.2.5
                 U lseek@@GLIBC_2.2.5
                 U malloc@@GLIBC_2.2.5
                 U memchr@@GLIBC_2.2.5
                 U memcmp@@GLIBC_2.2.5
                 U memcpy@@GLIBC_2.2.5
                 U memmove@@GLIBC_2.2.5
                 U memset@@GLIBC_2.2.5
                 U mkdir@@GLIBC_2.2.5
                 U mkfifo@@GLIBC_2.2.5
                 U mount@@GLIBC_2.2.5
                 U nl_langinfo@@GLIBC_2.2.5
                 U open@@GLIBC_2.2.5
                 U opendir@@GLIBC_2.2.5
                 U openlog@@GLIBC_2.2.5
                 U poll@@GLIBC_2.2.5
                 U pthread_mutex_lock@@GLIBC_2.2.5
                 U pthread_mutex_unlock@@GLIBC_2.2.5
                 U pthread_rwlock_destroy@@GLIBC_2.2.5
                 U pthread_rwlock_init@@GLIBC_2.2.5
                 U pthread_rwlock_rdlock@@GLIBC_2.2.5
                 U pthread_rwlock_tryrdlock@@GLIBC_2.2.5
                 U pthread_rwlock_trywrlock@@GLIBC_2.2.5
                 U pthread_rwlock_unlock@@GLIBC_2.2.5
                 U pthread_rwlock_wrlock@@GLIBC_2.2.5
                 U qsort@@GLIBC_2.2.5
                 U read@@GLIBC_2.2.5
                 U readdir@@GLIBC_2.2.5
                 U readlink@@GLIBC_2.2.5
                 U realloc@@GLIBC_2.2.5
                 U realpath@@GLIBC_2.3
                 U regcomp@@GLIBC_2.2.5
                 U regexec@@GLIBC_2.3.4
                 U regfree@@GLIBC_2.2.5
                 U select@@GLIBC_2.2.5
                 U setlocale@@GLIBC_2.2.5
                 U sigaction@@GLIBC_2.2.5
                 U sigaddset@@GLIBC_2.2.5
                 U sigemptyset@@GLIBC_2.2.5
                 U sigprocmask@@GLIBC_2.2.5
                 U snprintf@@GLIBC_2.2.5
                 U sprintf@@GLIBC_2.2.5
                 U sscanf@@GLIBC_2.2.5
                 U statfs@@GLIBC_2.2.5
                 U strcasecmp@@GLIBC_2.2.5
                 U strchr@@GLIBC_2.2.5
                 U strcmp@@GLIBC_2.2.5
                 U strcspn@@GLIBC_2.2.5
                 U strdup@@GLIBC_2.2.5
                 U strerror@@GLIBC_2.2.5
                 U strlen@@GLIBC_2.2.5
                 U strncasecmp@@GLIBC_2.2.5
                 U strncmp@@GLIBC_2.2.5
                 U strncpy@@GLIBC_2.2.5
                 U strrchr@@GLIBC_2.2.5
                 U strspn@@GLIBC_2.2.5
                 U strstr@@GLIBC_2.2.5
                 U strtod@@GLIBC_2.2.5
                 U strtok@@GLIBC_2.2.5
                 U strtol@@GLIBC_2.2.5
                 U sysconf@@GLIBC_2.2.5
                 U tcdrain@@GLIBC_2.2.5
                 U tcflush@@GLIBC_2.2.5
                 U tcgetattr@@GLIBC_2.2.5
                 U tcsetattr@@GLIBC_2.2.5
                 U textdomain@@GLIBC_2.2.5
                 U time@@GLIBC_2.2.5
                 U tolower@@GLIBC_2.2.5
                 U toupper@@GLIBC_2.2.5
                 U towlower@@GLIBC_2.2.5
                 U towupper@@GLIBC_2.2.5
                 U unlink@@GLIBC_2.2.5
                 U usleep@@GLIBC_2.2.5
                 U vfprintf@@GLIBC_2.2.5
                 U vsnprintf@@GLIBC_2.2.5
                 U vsyslog@@GLIBC_2.2.5
                 U waitpid@@GLIBC_2.2.5
                 U wcschr@@GLIBC_2.2.5
                 U wcslen@@GLIBC_2.2.5
                 U wmemchr@@GLIBC_2.2.5
                 U wmemcmp@@GLIBC_2.2.5
                 U wmemcpy@@GLIBC_2.2.5
                 U wmemmove@@GLIBC_2.2.5
                 U wmemset@@GLIBC_2.2.5
                 U write@@GLIBC_2.2.5

--WYTEVAkct0FjGQmd--

