Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b8Y3g-0003L8-S0
	for mharc-grub-devel@gnu.org; Thu, 02 Jun 2016 15:13:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43942)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1b8Y3e-0003IO-8r
	for grub-devel@gnu.org; Thu, 02 Jun 2016 15:13:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1b8Y3d-0007Ys-9W
	for grub-devel@gnu.org; Thu, 02 Jun 2016 15:13:30 -0400
Received: from mail-io0-x22e.google.com ([2607:f8b0:4001:c06::22e]:34150)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1b8Y3d-0007YK-4U
	for grub-devel@gnu.org; Thu, 02 Jun 2016 15:13:29 -0400
Received: by mail-io0-x22e.google.com with SMTP id p194so55514289iod.1
	for <grub-devel@gnu.org>; Thu, 02 Jun 2016 12:13:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=LfGIp9t1M56XaBbTRBCSRnaMC9XdpZ+m87SEQiePVMg=;
	b=n/Bt+pUVue3A6YDj+4O5cO9CC1X2ihvrRc0wWM5kltetXFkrKPB7glqTNDBTOQR0Qc
	cscmKKUEZ/vjo/dUn4wPrs2CAfUeQxFv1h6G2hKa7i9548O9wwpROl55mpPwjwKn3767
	8E3TUAvU4Gnn2JUFcFFFuELwffRWsCTK2hgTb7EmyPzPjjTUsphINBDNODmBod6sag0Z
	C/PNoe1gXwe9c1LjrZr10hfwWh6xwNsl5KNNjtkCNjG/ezedHO2k73Lkq9ZpDoCL/dmw
	qV0NgJc0wHD9iRLC6AU3Z3zQCFLIMx/bTqZpt8IBF6zcEzKmBOLs12mZ1EYVePpvzcvS
	Utog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=LfGIp9t1M56XaBbTRBCSRnaMC9XdpZ+m87SEQiePVMg=;
	b=QRWiPZVoYn6GewwTzHDi/884HhHp5nrFR8/NmjAVNw3lkty0B7qV/LC8RSuOdjtpg2
	meyKfbrbnH1e4+TOBpDnUbXK3FA9NSV0rIdGFUcmlTfNaEq97n8WKARm27kwfBVHUV5j
	HWoYURRZGh9DhYNrLt1dZcHme9kAHjrc7UiYuHuVsMZM6cjYIpVnp0Sa9/3XpLftaKVX
	telBdczLxNc2m7JC0qRA4D4QM0euVt8/Z3dITenuc/09jbwq4PaCKt9giDa4Y+GGP3WM
	rdY+2Ug8MZzRQdLaNVxW9rAqWfWvF1so87q2ZX5sWzO0vtS6OGhdPU6QKXpJLJ0fBaGZ
	wpFQ==
X-Gm-Message-State: ALyK8tKE7AVWOXh6wCfrFBgQEG3T25b4QL+bdULdOaqdm6DSke9DRWtHiI+1XzlmCatvvPfX6XFR6aVMnnRSnw==
MIME-Version: 1.0
X-Received: by 10.107.162.131 with SMTP id l125mr456583ioe.84.1464894808418;
	Thu, 02 Jun 2016 12:13:28 -0700 (PDT)
Received: by 10.36.28.70 with HTTP; Thu, 2 Jun 2016 12:13:28 -0700 (PDT)
Date: Thu, 2 Jun 2016 12:13:28 -0700
Message-ID: <CAA0a8nUVvpiEsPKz7-1tR0KnvQ9AphiHsNgN3KWksVS9JKrmFw@mail.gmail.com>
Subject: Question: How to force GRUB module dependency?
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1140fabeb092df053450664d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22e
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
X-List-Received-Date: Thu, 02 Jun 2016 19:13:31 -0000

--001a1140fabeb092df053450664d
Content-Type: text/plain; charset=UTF-8

Hi,

If there are two modules that have the same function names.  Is there a way
to force a 3rd module to pick up the right dependency?

For example:
Mod A and mod B both contain function_foo

Mod C uses function_foo.

Right now, mod C is using function_foo in mod B, is there a way I can force
mod C to use function_foo in mod A?

Thanks,
Mat Troi

--001a1140fabeb092df053450664d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div>Hi,<br><br></div>If there are two modules t=
hat have the same function names.=C2=A0 Is there a way to force a 3rd modul=
e to pick up the right dependency?<br><br></div><div>For example:<br></div>=
<div>Mod A and mod B both contain function_foo<br><br></div><div>Mod C uses=
 function_foo.<br><br></div><div>Right now, mod C is using function_foo in =
mod B, is there a way I can force mod C to use function_foo in mod A?<br></=
div><div><br></div>Thanks,<br></div>Mat Troi<br></div>

--001a1140fabeb092df053450664d--

