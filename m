Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbGUf-0005fa-Ou
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 12:16:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbGUe-0005fT-PI
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:16:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbGUZ-0005eZ-Dp
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:16:03 -0400
Received: from [199.232.76.173] (port=57909 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbGUZ-0005eW-7m
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:15:59 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:52979)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbGUY-0001Gr-Gi
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:15:58 -0400
Received: by fxm1 with SMTP id 1so102023fxm.31
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 09:15:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=UJeaH2KpCL7vaJM1Olc653r2oc17gG3RufFeCqgyJww=;
	b=kgU/2YbxRcOhnV/bshYs+x+QZPv/GVa6i2+HoSSeLkupxT9UQ2sWeelRf4d7MM7d+g
	b/xMM1qYWJVlTP8BzxVZtMGr/0jTasWvtk/JPr0eo7oMQJPFxV9kn0dXXQNAql4urTFP
	VmVUMLFaoYeTah2DrVruVHrLGYxZwnhEK4Ok8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oXiTPVKJFUkMAU5DpRw7YTu2H46I5WMvMR+PtXxUsyKZsb3AL313590w3xjMYjuE1H
	2QR837CLBDR/q0kcu1MIi/F8+74Iak6LS/kWq1tcxlx61APoExfU7LJ0kld4TOb9US1d
	Fy9bnZMM2cd9Fa4KjLpL8P/pXK15cL5gjPGPA=
MIME-Version: 1.0
Received: by 10.204.7.151 with SMTP id d23mr120134bkd.211.1250093756273; Wed, 
	12 Aug 2009 09:15:56 -0700 (PDT)
In-Reply-To: <d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
Date: Wed, 12 Aug 2009 18:15:56 +0200
Message-ID: <d7ead6de0908120915o49f421d6o1cdd47f7f514ebc@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Wed, 12 Aug 2009 16:16:05 -0000

On Wed, Aug 12, 2009 at 6:10 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
>> This is based on previous work in GRUB Legacy by Kristian and Peter
>> (CCed). Peter tells me that Red Hat has an assignment already on file,
>> and it looks like mine is finally making some progress ...
> We would need RedHat and Kristian to sign some papers.
>
> Constants are i386-pc specific. In particular left and right shift are
> distinguished but not ctrl or alt. We should either distinguish them
> all or none.
Another possible problem is about configuration - configuration tool
has to know if 0 timeout is permissible. It depends on both platform
and used driver. But since this probably won't ever be a default
config for mainline it's not our headache ;)

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


