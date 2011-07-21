Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjheX-0006Pr-VO
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2011 21:02:14 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34700)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neverforget_2002@163.com>) id 1QjheU-0006ON-L0
	for grub-devel@gnu.org; Wed, 20 Jul 2011 21:02:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neverforget_2002@163.com>) id 1QjheS-0008QM-S7
	for grub-devel@gnu.org; Wed, 20 Jul 2011 21:02:10 -0400
Received: from m50-132.163.com ([123.125.50.132]:50975)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neverforget_2002@163.com>) id 1QjheR-0008PV-Gi
	for grub-devel@gnu.org; Wed, 20 Jul 2011 21:02:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Received:Message-ID:Date:From:User-Agent:
	MIME-Version:To:CC:Subject:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding; bh=WrIzhtLpYNdr4Qo5ktx7BIy8JX0qOE52TK
	Qdca/p1wo=; b=iaklh7fYgFpuuyzKcM1Qv8b8YtIIrr642bd9PO6/Dy56bydeu4
	IrGi0W7Cofd+eCVQ32tDo+Ye4a7ycDstbNQzKw58fZP7pJoB8CdQS9WIZHe17SlP
	G5gcwECqo7sXokna/lNKGzY/LvC5TdlhVX9eNljA7noOSB/UiCvYcEteE=
Received: from [10.2.8.35] (unknown [152.104.150.33])
	by smtp2 (Coremail) with SMTP id DNGowKDbL3aBeidOJ9ApAA--.6739S2;
	Thu, 21 Jul 2011 09:01:54 +0800 (CST)
Message-ID: <4E277A81.1050807@163.com>
Date: Thu, 21 Jul 2011 09:01:53 +0800
From: Cui Lei <neverforget_2002@163.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:5.0) Gecko/20110627 Thunderbird/5.0
MIME-Version: 1.0
To: =?UTF-8?B?6rmA66+87KSA?= <goodwin7hongyang@gmail.com>
Subject: Re: Alternative booting method for grub2
References: <4E263FDD.8010303@163.com> <4E26A33C.8080501@gmail.com>
In-Reply-To: <4E26A33C.8080501@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: DNGowKDbL3aBeidOJ9ApAA--.6739S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU7YFCUUUUU
X-CM-SenderInfo: pqhyv25iruwvdwbsiiqs6rljoofrz/xtbByx6DNkX0Lkd3wwAAsM
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 123.125.50.132
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Jul 2011 01:02:12 -0000

the *.mod file should be in the same folder with the *.lst file.
> Thank you very much, Cui Lei.
> I find moddep.lst is in /boot/grub and /usr/lib/grub/i386-pc/.
> If I command as root in that folder, the result
>
> grub-mkimage: error: cannot stat ./pc.mod.
>
> please help me.
>



