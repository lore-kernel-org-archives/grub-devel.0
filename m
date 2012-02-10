Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvwM0-00035T-8D
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 14:41:56 -0500
Received: from eggs.gnu.org ([140.186.70.92]:58328)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RvwLx-00034A-O2
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:41:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RvwLw-0001NK-Ry
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:41:53 -0500
Received: from mail-wi0-f169.google.com ([209.85.212.169]:48396)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RvwLw-0001NB-Lg
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:41:52 -0500
Received: by wibhj13 with SMTP id hj13so2882418wib.0
	for <grub-devel@gnu.org>; Fri, 10 Feb 2012 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=XeA69pNQOU6A5nlbmJmQqagW9oTZu2CEuL4N1JV6SAI=;
	b=sXedp9FC4KTViFBmtpExE5zaUaLdsz7VyMnti3tdi/cNdTbCja3j7GerqSZVyHDj3d
	qM8oOyHyMxQrFe2mA/0w8l0HJ64I2u34KXmz1csa3RTaFQzulantpDMhray0c/R49UZu
	H82BTn+CMVs6pqWF5scFgn0HxQdKedzYpmg70=
Received: by 10.216.138.36 with SMTP id z36mr2863826wei.22.1328902911862;
	Fri, 10 Feb 2012 11:41:51 -0800 (PST)
Received: from debian.x201.phnet (93-93.203-62.cust.bluewin.ch. [62.203.93.93])
	by mx.google.com with ESMTPS id q7sm5323217wix.5.2012.02.10.11.41.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 10 Feb 2012 11:41:50 -0800 (PST)
Message-ID: <4F3572FB.5020402@gmail.com>
Date: Fri, 10 Feb 2012 20:41:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120104 Icedove/8.0
MIME-Version: 1.0
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Various build failures in current bzr tree
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
	<20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
	<20120209205603.GZ27742@caffeine.csclub.uwaterloo.ca>
	<4F34509C.5050005@gmail.com>
	<20120210155450.GB27742@caffeine.csclub.uwaterloo.ca>
	<4F3541A4.10502@gmail.com>
	<20120210181823.GD27742@caffeine.csclub.uwaterloo.ca>
	<4F356983.40905@gmail.com>
	<20120210191226.GI27742@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20120210191226.GI27742@caffeine.csclub.uwaterloo.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.169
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
X-List-Received-Date: Fri, 10 Feb 2012 19:41:54 -0000

On 10.02.2012 20:12, Lennart Sorensen wrote:
> root@rceng03new:~# grub-probe -t partmap -d /dev/md0
>
> root@rceng03new:~#
Found the error: diskfilter uses raw disks with offsets rather than 
partitions. Will fix soon.

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


