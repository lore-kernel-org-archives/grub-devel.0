Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b39j5-0005rC-A8
	for mharc-grub-devel@gnu.org; Wed, 18 May 2016 18:13:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39893)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <charles@dyfis.net>) id 1b39j3-0005qz-7m
	for grub-devel@gnu.org; Wed, 18 May 2016 18:13:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <charles@dyfis.net>) id 1b39j1-0007ir-8C
	for grub-devel@gnu.org; Wed, 18 May 2016 18:13:56 -0400
Received: from mail-ig0-x230.google.com ([2607:f8b0:4001:c05::230]:35396)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <charles@dyfis.net>) id 1b39j1-0007id-0j
	for grub-devel@gnu.org; Wed, 18 May 2016 18:13:55 -0400
Received: by mail-ig0-x230.google.com with SMTP id bi2so103956763igb.0
	for <grub-devel@gnu.org>; Wed, 18 May 2016 15:13:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dyfis.net; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=YnSlOwQk3OmA5SI/GLjKykBfHrhg0obrB0w2RqTiplc=;
	b=swMamnBwbQ9GcPQEDnViCdBgWVPDeHwvxRcEKVsWY+T8pF/D709DnHjTE65oAHy3E4
	B9TmF/0KaZc/jHiImEkfNTjfbSIWqkvZxC1qamX60z+0rw0PgcfvOAetuJk8Fk+Q6epC
	qpU9b+f3FhwqhO/RNflk2PIeqRBRUEE98XPZ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=YnSlOwQk3OmA5SI/GLjKykBfHrhg0obrB0w2RqTiplc=;
	b=TB5kPcurjmctMUv46bOnqrgDLPSeaiL58hzMLF3ai2yuC1RcdUnpzkARhKpqsOQVq4
	aQMLccbQSd86scn9lnO+j8Mvsm46hJt+Jzf5orU3Q+7hUPhr1X84wFOe3O4yWDLMbQJ2
	0CZAi6Gpwd5DmBABwOhugzoJAm5nQ5+tYIN8pqnJKcvCb3CcOvH6TUJ8pK6VmqFwJzxO
	mIN1+aEMsKsTRLO4Qjy0MBXtOQ49k8CmF47TTfdlCuJwPwok0hnTZ2+9OyIsqK3XLBre
	Y88PzOH3I6eT6kUBNfXC38xzSv/iRZ2XB8OM5xgEqAz+ex+w3ZO+YCuHTEX4JciTv+Ia
	aqsQ==
X-Gm-Message-State: AOPr4FVQGTYgrK5kzfQS4s7I8wEX4tlUIDKSOxQ7mPTX9DPy9xeIQ1K5cGDe1XKsgV2v8O6TPBt4TJ+52taHGw==
X-Received: by 10.50.154.162 with SMTP id vp2mr282357igb.15.1463609634014;
	Wed, 18 May 2016 15:13:54 -0700 (PDT)
MIME-Version: 1.0
From: Charles Duffy <charles@dyfis.net>
Date: Wed, 18 May 2016 22:13:44 +0000
Message-ID: <CAEHm_shA+kLfr6VCnOMJNM46Fhurm8E=35Xed8gqUFWFtPYNkg@mail.gmail.com>
Subject: Debugging modules built into a GRUB image w/ gdb
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=14dae93407f35379090533252ce9
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 May 2016 22:13:58 -0000

--14dae93407f35379090533252ce9
Content-Type: text/plain; charset=UTF-8

Howdy --

I'm trying to track down an issue encountered wherein a grub.cfg on a
memdisk is only successfully loaded with check_signatures=no, despite
grub_pubkey_open containing code which appears to explicitly exempt the
case where io->device->disk->id == GRUB_DISK_DEVICE_MEMDISK_ID from
enforcement.

My grub EFI binary is built with grub-mkimage, with a complete list of
required module names passed on the command line. When I attach with gdb,
grub_dl_head is a null pointer, so dump_module_sections never executes in
load_all_modules, and I don't get symbols loaded -- particularly for
verify.mod, that being of immediate interest.

Pointers?

--14dae93407f35379090533252ce9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Howdy --<div><br></div><div>I&#39;m trying to track down a=
n issue encountered wherein a grub.cfg on a memdisk is only successfully lo=
aded with check_signatures=3Dno, despite grub_pubkey_open containing code w=
hich appears to explicitly exempt the case where io-&gt;device-&gt;disk-&gt=
;id =3D=3D=C2=A0GRUB_DISK_DEVICE_MEMDISK_ID from enforcement.</div><div><br=
></div><div>My grub EFI binary is built with grub-mkimage, with a complete =
list of required module names passed on the command line. When I attach wit=
h gdb, grub_dl_head is a null pointer, so dump_module_sections never execut=
es in load_all_modules, and I don&#39;t get symbols loaded -- particularly =
for verify.mod, that being of immediate interest.</div><div><br></div><div>=
Pointers?</div></div>

--14dae93407f35379090533252ce9--

