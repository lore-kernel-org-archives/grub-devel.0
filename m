Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a2NFW-0001oO-FV
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2015 12:55:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51700)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a2NFT-0001oH-Te
	for grub-devel@gnu.org; Fri, 27 Nov 2015 12:55:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a2NFQ-0000ua-Od
	for grub-devel@gnu.org; Fri, 27 Nov 2015 12:55:55 -0500
Received: from mail-lf0-x229.google.com ([2a00:1450:4010:c07::229]:34274)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a2NFQ-0000uL-Hd
	for grub-devel@gnu.org; Fri, 27 Nov 2015 12:55:52 -0500
Received: by lffu14 with SMTP id u14so137078368lff.1
	for <grub-devel@gnu.org>; Fri, 27 Nov 2015 09:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type:content-transfer-encoding;
	bh=731JDxTtGYy6CLrPsBakLNYEJOlfnNmhKVohlc2QKL8=;
	b=TrnDZpzKt6okrwNm682c+SSzR77VfHi/811JD6Ceslwd4OGAf06R/bsTBHOHeOU7fZ
	0v93xaKVndYPweiHKTfdFcQ4SR174RhnZiIecXGE6ymwA99mKAq41ohcAwSCNQxKLYo1
	76GSPKjR1Xs19bEiBC2mGSCV895MrHA40W3zgG7ARBlDdUvrOZYySrMfVW1tg/0GrQVm
	Imkbwr9E3FZV1sj9pdAdGW1XvhsHQaH41ksLvLz9jXOZuK0ZBzo93TXHdZFKfLOKhCMd
	UHFMP3ob44IAPyMyiJcy346mR+C/a2AvJS7a1Ek+mGFEWyu02FNS1zFheEAUMg8FmWnw
	EXUA==
X-Received: by 10.112.142.70 with SMTP id ru6mr4528517lbb.51.1448646951734;
	Fri, 27 Nov 2015 09:55:51 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247])
	by smtp.gmail.com with ESMTPSA id q8sm5085959lbr.1.2015.11.27.09.55.50
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 27 Nov 2015 09:55:50 -0800 (PST)
Subject: Re: [PATCH] calibrate_tsc(): use the Stall() EFI boot service on
	GRUB_MACHINE_EFI
To: The development of GNU GRUB <grub-devel@gnu.org>, vkuznets@redhat.com,
	decui@microsoft.com, pjones@redhat.com, lersek@redhat.com
References: <1416992361-4167-1-git-send-email-lersek@redhat.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <56589925.20207@gmail.com>
Date: Fri, 27 Nov 2015 20:55:49 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
In-Reply-To: <1416992361-4167-1-git-send-email-lersek@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c07::229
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
X-List-Received-Date: Fri, 27 Nov 2015 17:55:57 -0000

26.11.2014 11:59, Laszlo Ersek пишет:
> HyperV Gen2 virtual machines have no PIT; guest code should rely on UEFI
> services instead.
> 


Could you retest with current master? It now supports multiple methods
to calibrate TSC and should avoid PIT on UEFI systems.

