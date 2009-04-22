Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwZAH-0001ch-3K
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2009 05:54:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwZAD-0001bo-67
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:54:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwZA8-0001Xx-Ba
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:54:44 -0400
Received: from [199.232.76.173] (port=43900 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwZA8-0001Xi-5e
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:54:40 -0400
Received: from mx20.gnu.org ([199.232.41.8]:24264)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <urjaman@gmail.com>) id 1LwZA7-0004D9-OC
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:54:39 -0400
Received: from wf-out-1314.google.com ([209.85.200.168])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1LwZA6-0008BI-8n
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:54:38 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2576583wfg.24
	for <grub-devel@gnu.org>; Wed, 22 Apr 2009 02:54:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wOxiGUYV3/+TuPWvEdrd/MaSuhoZ9L22gLTXn8dlVF0=;
	b=ZSr+YgS35DSKs8oxA36vKUvv5FCISbeBd5RCtKa5AKFTqxaBGu/6j3Jctu+/AQ5S7e
	vv9vJah92nApjXc76H8esYQqnR4XZyMcnIjfeQ5906T8y0rI8degZvEVUBdSwnrnUbLn
	u6/vi3Dd/mPAn6bTfC3fhF5aVB9Vx2/Zp3D5s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=LNV9NsYv1/KTUkKJGOc8vWclKZFggLhjcP4tCPLcQwqTCrxx6dePvf49IfIhtwLHEK
	klPCYGDqkjzSAO3YGcIpQSET1BH+KnWnnZd4oVNVCjrGAue52ZreV/MYs/nsM//7Aii+
	j5CKX9XnuFS5z+N3oAjegJfGGC2aOSPNSEtj8=
MIME-Version: 1.0
Received: by 10.142.180.10 with SMTP id c10mr1890042wff.12.1240394075736; Wed, 
	22 Apr 2009 02:54:35 -0700 (PDT)
In-Reply-To: <49ECF00D.4040000@asklandd.dk>
References: <49ECF00D.4040000@asklandd.dk>
Date: Wed, 22 Apr 2009 12:54:35 +0300
Message-ID: <460f92b70904220254g16bc0028vc0c85e0e659788f2@mail.gmail.com>
From: Urja Rannikko <urjaman@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Trouble booting CF card in PCMCIA port from GRUB2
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
X-List-Received-Date: Wed, 22 Apr 2009 09:54:46 -0000

Hi,

> grub> ls
> (ata0) (ata0,1) (ata0,2) (ata0,3)
>
> As you see, only ata0 is shown, which is the target laptop's harddrive.
> =C2=A0The PCMCIA slot or the card in it isn't shown!

The problem is that grub2 would need a driver for the PCMCIA host
controller - that would enable the PCMCIA CF-card to be seen by the
ata driver (AFAIK).
I'm thinking that you have 3 options:
- boy a laptop IDE<->CF adapter and put the CF card to where the
laptop's main hard disk is (install grub2 on the CF)
- use linux+kexec (as already said)
- or wait for somebody to write (or write it yourself) a PCMCIA
subsystem for grub2


