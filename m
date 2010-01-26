Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZc5k-0004xm-Cl
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 22:27:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZc5i-0004wR-6O
	for grub-devel@gnu.org; Mon, 25 Jan 2010 22:27:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZc5d-0004vi-Qs
	for grub-devel@gnu.org; Mon, 25 Jan 2010 22:27:45 -0500
Received: from [199.232.76.173] (port=47938 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZc5d-0004vc-KO
	for grub-devel@gnu.org; Mon, 25 Jan 2010 22:27:41 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:63583)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NZc5d-0007er-9K
	for grub-devel@gnu.org; Mon, 25 Jan 2010 22:27:41 -0500
Received: by fxm8 with SMTP id 8so3287895fxm.26
	for <grub-devel@gnu.org>; Mon, 25 Jan 2010 19:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6QG6qFghJ0ABnjiNZUv0aAcmM1XHoWUNpMBaMDyJ35U=;
	b=xD0vzE2EN1lAg79NRlep88E58hWD7EgRKMRTzMxZPjbFez2YpYQfgBhJBezXR13wQ1
	B/Q5qDWIqZdhsJEdfT//x06I8MnZGpVxPv10lFCuj8sCLgfJPTLqFFY+uRA8oYncc3Ru
	eXle3M3uc6Nwpz/Lhgwmp/aV9UV744tR5/nCA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=h+nQ7N9pELmDgyfCS3HSNTjVyCmGIlTkyMEgPAYPw+WZ3KGW8J1OgWcH6rdEtKH/fR
	slzigzbgt7zPlWiI/Y7nI7vK9wjPTTwiHvPTA1mrRPZgYbCnGLce/7961tYdugrc5HgC
	1tK9Qd6wKBAibpSXCduXB0oXrh8cU18sejxXw=
MIME-Version: 1.0
Received: by 10.239.189.13 with SMTP id r13mr839609hbh.92.1264476459958; Mon, 
	25 Jan 2010 19:27:39 -0800 (PST)
In-Reply-To: <20100125212254.GP6676@riva.ucam.org>
References: <3c6a49541001250522m3ae8370fp6efaf8cba788a59e@mail.gmail.com>
	<2e59e6971001251312t36354e3dpeecbfc9fa88a13ee@mail.gmail.com>
	<20100125212254.GP6676@riva.ucam.org>
Date: Mon, 25 Jan 2010 21:27:39 -0600
Message-ID: <2e59e6971001251927q50d66a43m8e6f4c703df188bf@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Changes in GRUB help
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Jan 2010 03:27:46 -0000

On Mon, Jan 25, 2010 at 3:22 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Mon, Jan 25, 2010 at 03:12:51PM -0600, richardvoigt@gmail.com wrote:
>> On Mon, Jan 25, 2010 at 7:22 AM, KESHAV P.R. <skodabenz@gmail.com> wrote=
:
>> > Yes, the patch definitely works. It is part of Fedora's GRUB2 src-rpm
>> > package. But I changed the 10_linux.in file manually before compiling =
grub2.
>> > The strange thing is that even without any initrd line in the menuentr=
y, the
>> > Fedora system boots successfully (my guess is that the Fedora's kernel
>> > searches for its compatible initramfs file without relying on grub or
>> > grub2).
>>
>> Linux initramfs is inside the kernel binary, not a separate file, and
>> so needs no extra support from the bootloader.
>
> Linux *can* behave this way if you want it to, but most distributions do
> not set it up like that. =C2=A0This mode is usually only used by self-bui=
lt
> kernels, and it's not universal even there since sometimes it's more
> convenient to be able to change the initramfs separately.

Linux 2.6 MUST have an initramfs.  You can either embed one inside the
kernel or let the kernel create one dynamically with hardcoded
content.

I suspect you're thinking of initrd, which is optional.  After
creating or copying the initramfs from within the kernel image (thus
establishing a ramfs mount point), the kernel will decode and copy the
content of any initrd selected by the bootloader to the mounted ramfs.

>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


