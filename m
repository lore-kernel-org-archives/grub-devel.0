Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSX08-0000VE-Le
	for mharc-grub-devel@gnu.org; Wed, 06 Jan 2010 09:36:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSX06-0000U0-I9
	for grub-devel@gnu.org; Wed, 06 Jan 2010 09:36:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSX02-0000RH-NN
	for grub-devel@gnu.org; Wed, 06 Jan 2010 09:36:42 -0500
Received: from [199.232.76.173] (port=43239 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSX02-0000R7-BD
	for grub-devel@gnu.org; Wed, 06 Jan 2010 09:36:38 -0500
Received: from n8.bullet.re3.yahoo.com ([68.142.237.93]:37762)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <tibor.lapohos@rogers.com>) id 1NSX01-0007WQ-V1
	for grub-devel@gnu.org; Wed, 06 Jan 2010 09:36:38 -0500
Received: from [68.142.237.89] by n8.bullet.re3.yahoo.com with NNFMP;
	06 Jan 2010 14:36:36 -0000
Received: from [66.196.97.133] by t5.bullet.re3.yahoo.com with NNFMP;
	06 Jan 2010 14:36:36 -0000
Received: from [127.0.0.1] by omp106.mail.re3.yahoo.com with NNFMP;
	06 Jan 2010 14:36:36 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 212587.8404.bm@omp106.mail.re3.yahoo.com
Received: (qmail 89683 invoked by uid 60001); 6 Jan 2010 14:36:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rogers.com; s=s1024;
	t=1262788596; bh=4LWzgiAzzlPodACnD+8+FgIO5vZ3x+Mor9b/ts6QxSI=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=6Ud9XOSjCTr2iQntRuo4QaXXzRz9qstb/1/b1kSFu54nqYdWob8BXcKIFUCQ8WUiuuw9+b1NLzSnMu1n3F0Fss2o2hjS0X22o8iRjUFUS9OQprTRkUSYX4+PQEdOsKcHsnRoUhjAP2DBARmGLsNgrNL3hXemjQnLkKM2J5ZRf7U=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=rogers.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=PwtINN8rfJ0G1S84/YTtNz7ohvWWtF63r8zhTJJnKDYeqIHth/1PAbuceNAKpSBhBw6cq6nVsferP7tdje59O+Dc6HYXw2HCny/MVjezviz1srI9kPuusiOpiocgkYOv4Y3eyxNTM1RPaktLwQDiDS9YrrGkQU/hz1efqH3pCjo=;
Message-ID: <9002.89135.qm@web88201.mail.re2.yahoo.com>
X-YMail-OSG: kSCYdWYVM1lD38WFKIuACLOJF4vLlEjampPTT2QxFrrEGN6uZYcY_zkT.fP7bXtJTr_MCGeUV3Z3e5dpywjTjZvIJev_C3xqQBwC9wLPGhalr1e95hcEpcsrOsD1HCWpn3RiXc2CIbGL0rA9qaHM7RZWgloS3WB7QXiKC2LOR03zKSWrFDpL_freMvEo5j3ItFH1NiXzbOCs68FSOXw0CMGHPvL7M3SjGR6hvXhp2WZDdpnqubLxSG52WffPMB_IVytUfsGwvYZ8wIX4Q4BFzdvmmMU_FfPETY_2zVeggM5w_fi7sCgGQohIRXfZFBBa.9tfoaDaq25Ok7.oGYVI6MzrC2V8tPVymRpm_I.aCynhGgksPx9QFrtDNJBfnPGlJY.FnRb.1H_Ctw--
Received: from [209.29.35.122] by web88201.mail.re2.yahoo.com via HTTP;
	Wed, 06 Jan 2010 06:36:35 PST
X-Mailer: YahooMailClassic/9.0.20 YahooMailWebService/0.8.100.260964
Date: Wed, 6 Jan 2010 06:36:35 -0800 (PST)
From: Lapohos Tibor <tibor.lapohos@rogers.com>
To: help-grub@gnu.org, grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Cc: 
Subject: Re: Embedding area too small... (GRUB2 on software RAID1)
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
X-List-Received-Date: Wed, 06 Jan 2010 14:36:43 -0000

Please find a correction to the description of the problem.

--- On Tue, 1/5/10, Lapohos Tibor <tibor.lapohos@rogers.com> wrote:

> ... and I got a warning and an=A0error message:=20
> "Embedding area is too small for
> core.img." and ...

It rather reads: "Your embedding area is unusually small.  core.img won't f=
it in it."

Thanks again,
Tibor



