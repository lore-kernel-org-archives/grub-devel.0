Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsAdA-00088C-Bg
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 10:26:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33143)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZsAd7-00082v-9h
	for grub-devel@gnu.org; Fri, 30 Oct 2015 10:26:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZsAd6-0008A6-De
	for grub-devel@gnu.org; Fri, 30 Oct 2015 10:26:09 -0400
Received: from mail-lb0-x22c.google.com ([2a00:1450:4010:c04::22c]:34852)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>)
	id 1ZsAd1-00088b-AK; Fri, 30 Oct 2015 10:26:03 -0400
Received: by lbbes7 with SMTP id es7so51632743lbb.2;
	Fri, 30 Oct 2015 07:26:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:cc:from:subject:message-id:date:user-agent:mime-version
	:content-type:content-transfer-encoding;
	bh=pkWL/StDSJsssRKPtlr/8lVdQ3fCyYO/P228dZA6aEw=;
	b=KRfthT3rmJAxATexa5QohEBMgrxiG4LS7v0ptlFVmcPOj05IjfXe+sCJ55EGpsj/DS
	6DHuP3/PiLzYIOTCj30CfJ4/Z6ZUvqnlogr5bNiCAiG+sr8Lzw83FNtEMyCSu9lbS7dA
	ioMrMRx5QgG3FKDLp5EynxJlRwhB38FWO0+I2liQZjKvwFv66PaS72YnKK6AXQTtaeYr
	ELFMXBl3xL7nJyQSPoTWTxEgYnWw86NxNkv+W7P3TIwhJZwcG7o474xM1N6zoN+jV7JT
	cwZG/aHlj2HgHZ7DNQ/Ax1/hLdduWtaM5W0feez57CYLbcsjobwfxRJsxlO586Jh0j1/
	urhA==
X-Received: by 10.112.11.231 with SMTP id t7mr4301921lbb.13.1446215162631;
	Fri, 30 Oct 2015 07:26:02 -0700 (PDT)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247])
	by smtp.gmail.com with ESMTPSA id zc3sm525492lbb.38.2015.10.30.07.26.01
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 30 Oct 2015 07:26:01 -0700 (PDT)
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Anonymous commit (empty Author and Committer)
Message-ID: <56337DF8.5050802@gmail.com>
Date: Fri, 30 Oct 2015 17:26:00 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22c
Cc: savannah-users@gnu.org, git@vger.kernel.org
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
X-List-Received-Date: Fri, 30 Oct 2015 14:26:10 -0000

See 
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=206676601eb853fc319df14cd3398fbdfde665ac

I was not even aware that this is possible. Is there anything on server 
side that can prevent it?

Would be good if commit were amended and force pushed to fix it.

