Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8dOp-0002d4-25
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 11:47:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8dOn-0002cz-Ol
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:47:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8dOl-0002cn-7y
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:47:08 -0400
Received: from [199.232.76.173] (port=34443 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8dOl-0002ck-2k
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:47:07 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:2418)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8dOk-0000di-H9
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:47:06 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1860415tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 08:47:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=1abm/ZFaubkhphDMkvslgQw3NrJYUbtiAnbF/TQTwp4=;
	b=kievH2RNpcfVhPeAn8NAkU7gKiZqJzzz2MPtvn7e4eTH4/3tRcAB4SQyq5CK0slj2z
	enrci8tApjBeLo9MfvAG5dLcBODP1OUXAzxppreyrS9tRVeYirjcoLGjFUUA5svZs5xn
	Wg4EvR/EOr13avCMV2++4gCuhWf9W7/mJgeUs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=a+6Z+qlRwGYLK3/QduxNfqjt6I7cIfK5YauOQrQmX5VYQqjAlIbkwfhdnpkKO40DDc
	sJrgJvt93XGsafzF79zofx7LiKmnqOILb2trr7rKyhPQiSKcPrTactdW7WsHDNLWc1RL
	6z4ScGeCR9Aue/BWnSuhYATxiHbofYy0cMibY=
Received: by 10.110.68.10 with SMTP id q10mr5525912tia.37.1213717624100;
	Tue, 17 Jun 2008 08:47:04 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 08:47:04 -0700 (PDT)
Message-ID: <ca0f59980806170847r7785ea44qb98945a595a63de@mail.gmail.com>
Date: Tue, 17 Jun 2008 23:47:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213716735.11567.6.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
	<1213594807.5323.8.camel@dv>
	<ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
	<20080616103345.z8afx71pssscs4oo-cebfxv@webmail.spamcop.net>
	<ca0f59980806170721t61ce9ceep3c262efe2d693250@mail.gmail.com>
	<20080617151708.GA7284@thorin> <1213716735.11567.6.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Tue, 17 Jun 2008 15:47:09 -0000

On Tue, Jun 17, 2008 at 11:32 PM, Pavel Roskin <proski@gnu.org> wrote:
> The real OpenFirmware fails to recognize modules embedded into the image
> by grub-mkimage.  I remember I spent some time fixing it, but it's
> broken again.

Hi,

Are you using the native compiler, or cross compile from i386 ? It
could have some effect.

-- 
Bean


