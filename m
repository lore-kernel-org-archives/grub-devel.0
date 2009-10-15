Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyTQx-00025N-HR
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2009 12:44:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyTQw-00024u-27
	for grub-devel@gnu.org; Thu, 15 Oct 2009 12:44:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyTQr-000240-LK
	for grub-devel@gnu.org; Thu, 15 Oct 2009 12:44:09 -0400
Received: from [199.232.76.173] (port=60241 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyTQr-00023x-GR
	for grub-devel@gnu.org; Thu, 15 Oct 2009 12:44:05 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:56460)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MyTQr-0004Fw-18
	for grub-devel@gnu.org; Thu, 15 Oct 2009 12:44:05 -0400
Received: by fxm1 with SMTP id 1so1314878fxm.31
	for <grub-devel@gnu.org>; Thu, 15 Oct 2009 09:44:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=L7OC06ZJwuvoWwfwdA427bXw4PTvHlPsogTM5e2yF0s=;
	b=SLddrcxf85kqB2oahCPPQ7ZBHBXmxYmgv+eY6LmX7RFnakfvZ5jYP2PCA//9+v+r1G
	uAHb4eQKAaJ1obAC70INlDZFY2NERRBZW9MyIdPhaZ4q6Of27rKlveAqzh0T1ZCsMzCQ
	B4HElC6S+unx1/SvwT8FDXUgIvFOQ9P0CRSV8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=XRL+gDJdlGExSg9MlS5EBcdYW+HC769dKii04hJ86sQOm7S9emWwvE+qHeZXkbvvkT
	ezILMH6w2hN/uYHjix10+zFxJVmdG71D9Cqb4ztVRDSiGMau+nXEFF0xdxnPgsGl+31y
	C0FAs2ajYsBRxheGgy5aokpZamKPgjQxRHrhc=
MIME-Version: 1.0
Received: by 10.86.254.23 with SMTP id b23mr431096fgi.21.1255625043079; Thu, 
	15 Oct 2009 09:44:03 -0700 (PDT)
In-Reply-To: <20091014164624.GB1739@thorin>
References: <b2ac5deb0910070652y4ebecc46o7d7cdc1012f9dbcb@mail.gmail.com>
	<1254926336.2818.5.camel@fz.local>
	<b2ac5deb0910120521w5ea01b0eje50500ee46ec878b@mail.gmail.com>
	<b1ebdcad0910121636j5fa9a946o24950fe0148f8d1@mail.gmail.com>
	<20091014164624.GB1739@thorin>
Date: Thu, 15 Oct 2009 17:44:03 +0100
Message-ID: <ad2655cb0910150944o42c37ed6w3b05d7fddab28733@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Handling multiple cores by GRUB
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
X-List-Received-Date: Thu, 15 Oct 2009 16:44:10 -0000

2009/10/14 Robert Millan <rmh@aybabtu.com>:
> But I don't think this would be desireable except in very specific situat=
ions,
> and I'm not sure which ones. =A0Perhaps loading a compressed file would b=
e an
> example (so that uncompression and disk poll can be done in parallel).
>

Not specifically related, but why is grub reading a file from a USB
stick so slow when compared with say reading the HD.
I mean slow, it is about 20 times slower here.


