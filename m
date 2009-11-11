Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N85Lz-0006Xm-Vt
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 00:02:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N85Lz-0006Xh-5J
	for grub-devel@gnu.org; Wed, 11 Nov 2009 00:02:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N85Lu-0006Vd-9M
	for grub-devel@gnu.org; Wed, 11 Nov 2009 00:02:46 -0500
Received: from [199.232.76.173] (port=53561 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N85Lu-0006Va-7V
	for grub-devel@gnu.org; Wed, 11 Nov 2009 00:02:42 -0500
Received: from mail-pz0-f192.google.com ([209.85.222.192]:58080)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N85Lt-0004Vl-K6
	for grub-devel@gnu.org; Wed, 11 Nov 2009 00:02:41 -0500
Received: by pzk30 with SMTP id 30so544285pzk.24
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 21:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=G13t04Z1YFL5WvTAQHMbANirW/OMSN0l8cvi7yeYW8Y=;
	b=IYWSfoRy7dgfMVs738yY4TH0cRMMPL4v+zNzVt7K/Yum9lWRHk8hIgVYeS6w9pw+Tq
	/CyB2JhZXcAGxYRs7nRnd1pVm2ioEiVtpoxyN8HAdp6P88EiKazD3UQoOC/nEs86BU/u
	GemWvpn2VFb1LOwgg2hFrCeuKIzv+ZeXkQG7g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=YaYYsk9a+y5HqVLtFbmMnNej5guzeh1AkMHBjNMzp6aanlFKsQWt2EFy5OzKfEJLpe
	hH+VJCrhTzVTJ+Qre7quLpuGP2eQvWLfIOm5BSmweU4jtYtqiChjOaAt8p4xFcYeTDyo
	RBh+t8U0Zk6BzU3s/tpnflrFQBoLj0CsAoKCY=
MIME-Version: 1.0
Received: by 10.140.132.7 with SMTP id f7mr58181rvd.296.1257915760677; Tue, 10 
	Nov 2009 21:02:40 -0800 (PST)
In-Reply-To: <alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
Date: Wed, 11 Nov 2009 13:02:40 +0800
Message-ID: <ca0f59980911102102t3cca9cdx6f58db6115aa8917@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature request: network devices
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
X-List-Received-Date: Wed, 11 Nov 2009 05:02:47 -0000

On Wed, Nov 11, 2009 at 12:32 PM, Seth Goldberg <Seth.Goldberg@sun.com> wro=
te:
> Hi,
>
> =A0Enhancing the TFTP & PXE boot capabilities of GRUB2 is extremely impor=
tant
> to our use of GRUB2, so if you're interested in doing this work, please l=
et
> me know so we can coordinate our efforts.

Hi,

Isn't TFTP and PXE boot support in GRUB2 ready ?

--=20
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


