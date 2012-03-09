Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5nSo-0007xV-IW
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 19:13:42 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56392)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S5nSl-0007wo-PO
	for grub-devel@gnu.org; Thu, 08 Mar 2012 19:13:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S5nSk-0001sV-7E
	for grub-devel@gnu.org; Thu, 08 Mar 2012 19:13:39 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:53508)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S5nSj-0001sM-Ud
	for grub-devel@gnu.org; Thu, 08 Mar 2012 19:13:38 -0500
Received: by wgbdr1 with SMTP id dr1so902283wgb.30
	for <grub-devel@gnu.org>; Thu, 08 Mar 2012 16:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=7XH8zitSSBZmxbKJXUU49SeCVCwxY5Or3WXl7I+rMPw=;
	b=Y3q7aHZr5RRI/0jp/eBeSbqO0JeZcpaUKRcM5D8yhfCu+c31NTjktTIxIqjajPYPnE
	RbS2fU7J0+h1HGl1IzN+nj/RilXdzZQeBYO6C+ybHY1ACtbCUeqqofey7yKyyIXHgmvM
	f5FmgJo83HXed4KXBaKi+sQM0UthrWPBegLDFxO9uAXvIUK2xA0ePxujYysTxJCbtZRZ
	DVmoZkNQSppKjSTPHF6W3tEPTJ4bjE/7Tg+UOmFK2QXKIlzzEkl5CK/loIMeYhtHmzf3
	lzitcsqrEaJXBjWDniHsXIQij9lCu0K1LnjUV34AQGbT2+gK+PXJcLmcEAhgo3n7mgcH
	ESIg==
Received: by 10.180.96.230 with SMTP id dv6mr493050wib.11.1331252015996;
	Thu, 08 Mar 2012 16:13:35 -0800 (PST)
Received: from debian.x201.phnet (47-234.197-178.cust.bluewin.ch.
	[178.197.234.47])
	by mx.google.com with ESMTPS id d7sm1086277wiz.6.2012.03.08.16.13.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 08 Mar 2012 16:13:33 -0800 (PST)
Message-ID: <4F594A95.9060103@gmail.com>
Date: Fri, 09 Mar 2012 01:11:01 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe seems to be having problems
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
Cc: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 09 Mar 2012 00:13:41 -0000

On 08.03.2012 21:15, Lennart Sorensen wrote:
> /usr/sbin/grub-probe --device-map= --target=abstraction --device /dev/md0
> still fails.
Do you have a verbose log?

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


