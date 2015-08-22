Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZT1Dp-00014x-18
	for mharc-grub-devel@gnu.org; Sat, 22 Aug 2015 01:20:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54702)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZT1Dn-00014X-71
	for grub-devel@gnu.org; Sat, 22 Aug 2015 01:20:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZT1Di-0006Ov-8f
	for grub-devel@gnu.org; Sat, 22 Aug 2015 01:20:03 -0400
Received: from mail-lb0-x232.google.com ([2a00:1450:4010:c04::232]:32874)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZT1Di-0006OP-0d
	for grub-devel@gnu.org; Sat, 22 Aug 2015 01:19:58 -0400
Received: by lbbsx3 with SMTP id sx3so54557482lbb.0
	for <grub-devel@gnu.org>; Fri, 21 Aug 2015 22:19:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=S1+0E83wXy8AYZVpRFcC0hN82hR5cNmcHN7rQi2t0WE=;
	b=h9S6Bcn6sDvnaAZGe8AS9WBMA2nGkgPb1hZLSIUR7JX0OrPKjyP8eZHvWXSuHf0C+M
	4Y3Ya1IDu5AnMhkm9EajRN1yfHND+HGusRZiKTtsj+eMf8eADyqnO2fLMTyOKsHyx7o+
	W0g0xmN7u7k4nATD82NSrCXbSKQlHsbrmk1g+vyBJ55dbtE5R56cb7IdDu4cckhh/uXw
	0FKmV1omCKXbN5TTjVi4CSigsX/3/s+4IpcS3bxby8soqLrRmEt7d6DFLYMi43GyLR1q
	4PXzzS+Z01TX08xNzq3zYqICfK2ECjiqg/Rn4HiIVn9OE0jexNuxMcWwKBKv3S43TqLt
	+kPg==
X-Received: by 10.152.43.194 with SMTP id y2mr10960681lal.29.1440220797225;
	Fri, 21 Aug 2015 22:19:57 -0700 (PDT)
Received: from [192.168.1.43] (ppp91-76-5-127.pppoe.mtu-net.ru. [91.76.5.127])
	by smtp.gmail.com with ESMTPSA id
	n2sm2948975lan.24.2015.08.21.22.19.56 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 21 Aug 2015 22:19:56 -0700 (PDT)
Message-ID: <55D8067B.7040706@gmail.com>
Date: Sat, 22 Aug 2015 08:19:55 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB release schedule?
References: <20150720182245.GC14894@redhat.com>	<55D7585B.7090508@fb.com>	<20150821171142.GM26663@l.oracle.com>	<55D76CE1.6040204@gmail.com>
	<20150821184157.GB1948@l.oracle.com> <55D7824B.7010008@gmail.com>
In-Reply-To: <55D7824B.7010008@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::232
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
X-List-Received-Date: Sat, 22 Aug 2015 05:20:04 -0000

21.08.2015 22:55, Bruce Dubbs пишет:
> but hangs after test_unset.
>

Yes, I noticed this as well. This smells like real bug as it just loads 
and runs several GRUB modules, there is no external dependency.

