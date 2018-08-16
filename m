Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fq8X8-0008WT-Fr
	for mharc-grub-devel@gnu.org; Wed, 15 Aug 2018 23:01:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fq8X6-0008UP-LF
	for grub-devel@gnu.org; Wed, 15 Aug 2018 23:01:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fq8Wx-0002gt-74
	for grub-devel@gnu.org; Wed, 15 Aug 2018 23:01:06 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:34831
	helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fq8Ww-0002e4-Q3
	for grub-devel@gnu.org; Wed, 15 Aug 2018 23:00:59 -0400
X-IronPort-AV: E=Sophos;i="5.43,368,1503331200"; d="scan'208";a="43519450"
Received: from unknown (HELO cn.fujitsu.com) ([10.167.33.5])
	by heian.cn.fujitsu.com with ESMTP; 16 Aug 2018 11:00:43 +0800
Received: from G08CNEXCHPEKD01.g08.fujitsu.local (unknown [10.167.33.80])
	by cn.fujitsu.com (Postfix) with ESMTP id 96F2D4B6AE12;
	Thu, 16 Aug 2018 11:00:41 +0800 (CST)
Received: from [10.167.226.60] (10.167.226.60) by
	G08CNEXCHPEKD01.g08.fujitsu.local (10.167.33.89) with Microsoft SMTP
	Server (TLS) id 14.3.399.0; Thu, 16 Aug 2018 11:00:45 +0800
Subject: Re: questions about relocator16.S
To: The development of GNU GRUB <grub-devel@gnu.org>, Vladimir 'phcoder'
	Serbinenko <phcoder@gmail.com>
References: <72c25ae5-3294-8bb0-4716-9044ff4b46f8@cn.fujitsu.com>
	<CAEaD8JOUy_X3D4TnBrBfuNDniO_6uQ1fiZ98cRpLmi3ChSFH5Q@mail.gmail.com>
From: Cao jin <caoj.fnst@cn.fujitsu.com>
Message-ID: <fd027c98-ee4d-f80b-cdad-d0e0f4ed87b5@cn.fujitsu.com>
Date: Thu, 16 Aug 2018 10:59:42 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOUy_X3D4TnBrBfuNDniO_6uQ1fiZ98cRpLmi3ChSFH5Q@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.167.226.60]
X-yoursite-MailScanner-ID: 96F2D4B6AE12.A824B
X-yoursite-MailScanner: Found to be clean
X-yoursite-MailScanner-From: caoj.fnst@cn.fujitsu.com
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 183.91.158.132
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Aug 2018 03:01:09 -0000

Sorry I don't see reply in time because I am not on the TO or CC list.

On 08/14/2018 04:36 PM, Vladimir 'phcoder' Serbinenko wrote:
> 
> 
> вт, 14 авг. 2018 г., 9:11 Cao jin <caoj.fnst@cn.fujitsu.com
> <mailto:caoj.fnst@cn.fujitsu.com>>:
> 
>     Hi,
> 
>       I am learning these code, and now have 2 questions:
> 
>     1. at the bottom of relocator_common.S, there is:
> 
>     LOCAL(jump_vector):
>             /* Jump location. Is filled by the code */
>             .long   0
>             .long   CODE_SEGMENT
> 
>     Since it is offset & segment selector value, why is not ".word
>     CODE_SEGMENT", is there any subtle difference?
> 
> i386 is little endian, so effectively it just reserves 2 bytes more and
> fills them with zeros.
> 

Yes, I think so.

> 
>     2. in relocator16.S, after "RELOAD_GDT", the other segment registers are
>     updated two times with DATA_SEGMENT & PSEUDO_REAL_DSEG, they are pretty
>     close, there is no memory read/write between them, so why we need the
>     updates with DATA_SEGMENT?
> 
> It's derived from older code that may have had accesses there. But it
> was tested on many CPUs and changing it risks triggering obscure bug in
> an obscure CPU
> 

I see.

Thanks very much for your explanation, Vladimir:)

-- 
Sincerely,
Cao jin



