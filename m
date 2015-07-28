Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZKACh-00017C-0D
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2015 15:06:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43367)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <oortwijn@gmail.com>) id 1ZKACe-00016j-QU
	for grub-devel@gnu.org; Tue, 28 Jul 2015 15:06:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <oortwijn@gmail.com>) id 1ZKACc-00084D-O9
	for grub-devel@gnu.org; Tue, 28 Jul 2015 15:06:16 -0400
Received: from mail-ig0-x234.google.com ([2607:f8b0:4001:c05::234]:33079)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <oortwijn@gmail.com>) id 1ZKACc-00083X-Ix
	for grub-devel@gnu.org; Tue, 28 Jul 2015 15:06:14 -0400
Received: by igbpg9 with SMTP id pg9so150470473igb.0
	for <grub-devel@gnu.org>; Tue, 28 Jul 2015 12:06:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=9cbgbz+QGJz0npqB0Ldu0yfnCqm9P7DKSHEI3rC81ts=;
	b=kgg+XLTW/dPvI/ThirFZsHBK6xpYizxZUlj1sbn5NLul+/A8A2hWfV7Sd3tnDPYEEK
	IFIO3jIqX5dEUkhcoBXQhcnk9/2nbH2JJV3wBiphBqGZwy4Z9linZO5q3UTPxgONYfV6
	iOeYRv2kXgW8xEUcuoBPebmexoQu8tWE4UmdZVIlLUyNSZR5G7PgdMQXenu6H2IY0zWK
	4/bO74B66RY7EMXsfiwz/rmLFTxCVF6WSmaX6BDHrBSv1Hm9hDv6YuZxoqdtg68JiEcr
	daxiBT7iUkEF9Drs3+8HhkIzEjZCRzCcFr5IoeVh9p+7D1ZGmJxGKD3rR+m77UIy+1K5
	iT2w==
X-Received: by 10.107.149.11 with SMTP id x11mr9121426iod.141.1438110374067;
	Tue, 28 Jul 2015 12:06:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.36.4.5 with HTTP; Tue, 28 Jul 2015 12:05:34 -0700 (PDT)
In-Reply-To: <20150728213024.21f27a1f@opensuse.site>
References: <CACRch+Y1Y5gAkwAZ62m9qWp84cxfwd8Y_3zmrc-18u5NUDTzLg@mail.gmail.com>
	<20150728213024.21f27a1f@opensuse.site>
From: Jeroen Oortwijn <oortwijn@gmail.com>
Date: Tue, 28 Jul 2015 21:05:34 +0200
Message-ID: <CACRch+bWm=pOqksEsDa2Cdi4G17M0iMJ_9kFuH-BhemWB00dpg@mail.gmail.com>
Subject: Re: Be File System identified as bfs
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::234
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Tue, 28 Jul 2015 19:06:18 -0000

On 28 July 2015 at 20:30, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> =D0=92 Tue, 28 Jul 2015 19:10:39 +0200
> Jeroen Oortwijn <oortwijn@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hello,
> >
> > Currently Grub identifies the Be File System as 'bfs'.
> > In Linux however, 'bfs' refers to the Boot File System [1] and 'befs'
> > refers to the Be File System.
> >
> > As a result, the os-prober utility (which uses grub-probe)
>
> where do you see it?
>
> fs_type () {
>         if (export PATH=3D"/lib/udev:$PATH"; type vol_id) >/dev/null 2>&1=
; then
>                 PATH=3D"/lib/udev:$PATH" vol_id --type "$1" 2>/dev/null
>         elif type blkid >/dev/null 2>&1; then
>                 blkid -o value -s TYPE "$1" 2>/dev/null
>         else
>                 return 0
>         fi
> }x

Utility os-prober uses grub-probe (and grub-mount) in 50mounted-tests
on line 48 [3]:
mounted=3D
if type grub-mount >/dev/null 2>&1 && \
   type grub-probe >/dev/null 2>&1 && \
   grub-mount "$partition" "$tmpmnt" 2>/dev/null; then
        mounted=3D1
        type=3D"$(grub-probe -d "$partition" -t fs)" || true
        if [ "$type" ]; then
                debug "mounted using GRUB $type filesystem driver"
        else
                debug "mounted using GRUB, but unknown filesystem?"
                type=3Dfuseblk
        fi
else

When running os-prober it outputs the following in the syslog:
Jul 28 20:54:53 Gromit os-prober: debug: running
/usr/lib/os-probes/50mounted-tests on /dev/sda6
Jul 28 20:54:54 Gromit 50mounted-tests: debug: mounted using GRUB bfs
filesystem driver
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/05efi
Jul 28 20:54:54 Gromit 05efi: debug: Not on UEFI platform
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/10freedos
Jul 28 20:54:54 Gromit 10freedos: debug: /dev/sda6 is not a FAT
partition: exiting
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/10qnx
Jul 28 20:54:54 Gromit 10qnx: debug: /dev/sda6 is not a QNX4 partition: exi=
ting
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/20macosx
Jul 28 20:54:54 Gromit macosx-prober: debug: /dev/sda6 is not an HFS+
partition: exiting
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/20microsoft
Jul 28 20:54:54 Gromit 20microsoft: debug: /dev/sda6 is not a MS
partition: exiting
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/30utility
Jul 28 20:54:54 Gromit 30utility: debug: /dev/sda6 is not a FAT
partition: exiting
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/40lsb
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/70hurd
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/80minix
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/83haiku
Jul 28 20:54:54 Gromit 83haiku: debug: /dev/sda6 is not a BeFS
partition: exiting
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/90linux-distro
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/90solaris
Jul 28 20:54:54 Gromit 50mounted-tests: debug: running subtest
/usr/lib/os-probes/mounted/efi

As you can see, it thinks /dev/sda6 a 'bfs' partition, causing script
83haiku to fail.


Kind regards,

Jeroen Oortwijn

[3] http://anonscm.debian.org/cgit/d-i/os-prober.git/tree/os-probes/common/=
50mounted-tests#n48

