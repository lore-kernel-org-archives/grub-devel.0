Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JRVXA-000772-GZ
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2008 11:41:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JRVX8-00075x-UF
	for grub-devel@gnu.org; Tue, 19 Feb 2008 11:41:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JRVX4-00074M-T2
	for grub-devel@gnu.org; Tue, 19 Feb 2008 11:41:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JRVX4-00074F-LZ
	for grub-devel@gnu.org; Tue, 19 Feb 2008 11:41:26 -0500
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JRVX4-0002nQ-0S
	for grub-devel@gnu.org; Tue, 19 Feb 2008 11:41:26 -0500
Received: by ti-out-0910.google.com with SMTP id a20so975254tia.10
	for <grub-devel@gnu.org>; Tue, 19 Feb 2008 08:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Ek2a9QXXGLZ+U7DaYss4AzNmR/HsiK+0lGbMLJlzFr0=;
	b=gH01Gv66MRUS1abtCAfaDeZeRvLBopireGK8sRzDreIPR3xZ+N/qjCH1s9KesUHi744jFlxJmJdHkPc9jkO6xRYb0y/cPzyUdfMFMUaEotpv0OylvKcmiUOMnPqwyI84gdHELIoPnz46YDtuASgeYcGMX4d6w1WJFcNsC+Hn9pM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=mtHg8MK8WYArTi4lUcs7gBtELCV+NessO1kJ6Z0+B4JVX7PuVt+cfSgt8KFfexPj0VDSdXMiMW6vt/R7aZSz3nTLggwoV3DQg0UJbXqBsIx+lceUampkcNGXZDU/KCw495V5/q94mC+UH1IWKbOp2u+heZxp443mCGxepTcDkgQ=
Received: by 10.110.92.8 with SMTP id p8mr4548727tib.20.1203439283513;
	Tue, 19 Feb 2008 08:41:23 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Tue, 19 Feb 2008 08:41:23 -0800 (PST)
Message-ID: <ca0f59980802190841j1462956ak89c248119efa40b5@mail.gmail.com>
Date: Wed, 20 Feb 2008 00:41:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980802161029j484e7c5erd60640e4c2fc05ad@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
	<fovk0e$j4c$1@ger.gmane.org>
	<ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
	<fp442l$dpl$1@ger.gmane.org>
	<ca0f59980802150614k5b1e1295s29c9a4648db73ed8@mail.gmail.com>
	<fp4mft$nog$1@ger.gmane.org>
	<ca0f59980802160843w57dd776bybd4bbec1d0479913@mail.gmail.com>
	<1203185563.5135.5.camel@k9.localnet>
	<ca0f59980802161029j484e7c5erd60640e4c2fc05ad@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Tue, 19 Feb 2008 16:41:31 -0000

On Feb 17, 2008 2:29 AM, Bean <bean123ch@gmail.com> wrote:
> On Feb 17, 2008 2:12 AM, walt <wa1ter@myrealbox.com> wrote:
> >
> > On Sun, 2008-02-17 at 00:43 +0800, Bean wrote:
> > > ...
> > > Anyway, i think the bsd module should be fine, here is the whole
> > > patch, if nobody objects, i would like to commit it soon...
> >
> > I vote yes, thanks.  I can boot freebsd directly, openbsd directly,
> > netbsd directly or using multiboot.  The only problem is that 'aout'
> > doesn't appear as one of the commands I can choose, so I couldn't
> > try it.  When I used grub-mkimage I included aout.mod -- should that
> > be needed in addition to bsd.mod?
> >
> > Great work, Bean, thanks.
>
> aout is shared code for a.out support, bsd module use it to load the
> a.out format kernel (/boot/loader in freebsd). you don't need to
> specify it directly, grub-mkimage can figure out bsd depend on aout
> and load it automatically.

Committed.

-- 
Bean


