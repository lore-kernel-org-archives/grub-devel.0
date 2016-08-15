Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bZHq5-0000Qk-9X
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2016 09:22:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40319)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson@comcast.net>) id 1bZ7t3-0005QP-0E
	for grub-devel@gnu.org; Sun, 14 Aug 2016 22:44:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson@comcast.net>) id 1bZ7sz-0004EU-SI
	for grub-devel@gnu.org; Sun, 14 Aug 2016 22:44:25 -0400
Received: from resqmta-po-10v.sys.comcast.net ([96.114.154.169]:54178)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson@comcast.net>) id 1bZ7sz-0004Dd-L1
	for grub-devel@gnu.org; Sun, 14 Aug 2016 22:44:21 -0400
Received: from resomta-po-01v.sys.comcast.net ([96.114.154.225])
	by resqmta-po-10v.sys.comcast.net with SMTP
	id Z7rxbjqCaHqolZ7rxbE4AU; Mon, 15 Aug 2016 02:43:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20140121; t=1471228997;
	bh=Yn9MWggNxvTa9SPXWgD0CF5ece6cdcfVujqQ0Bcrmn4=;
	h=Received:Received:To:Subject:From:Message-ID:Date:MIME-Version:
	Content-Type;
	b=ZWM56h1TVruTnoTawUXFcGppdzlByqzRyKUNXw2CNZlh+q1C8zooB0ibTooB7y8Po
	1WXMt8/xUbiY4nRpNeakkJ02/t+LzH7rFpjyG1DPctSvpDxxuvefZLSPl1qwTT+VRX
	DtE8rpiwjbOPviUyyVQwyZhxtNN98H/U7/BRNDmO7TWxL3uUjaUcQBG+GyzfOD1np9
	fy1AqWmCaD5xN1qqhO4kQWDuTe4KZTZFPaBePynCR+GmYf2Mo62C/kqxQ8OgEnQ3Jt
	aveutR5WdStaHqMFX57I0BBNMuQpgRl8iii3ijEp0Q9uUDfwtXw/UcRpuDNehNIfgr
	jGLCYbYVSvjaQ==
Received: from [IPv6:2601:602:9c00:cf41:a15c:1ca:cdf1:57a3]
	([IPv6:2601:602:9c00:cf41:a15c:1ca:cdf1:57a3])
	by resomta-po-01v.sys.comcast.net with SMTP
	id Z7rubL1h3dYnnZ7rxbB4NZ; Mon, 15 Aug 2016 02:43:17 +0000
To: skenton@ou.edu
References: 
Subject: Re: Grub module to return partuuid of a device such as (hd0, gpt1) at
	boot time
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Nick Vinson <nvinson@comcast.net>
Message-ID: <5023d411-cec2-71b1-98f2-6720ec236534@comcast.net>
Date: Sun, 14 Aug 2016 19:43:14 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfLqveGTWEu5RxsCiWSPi72QaLNxXs+G/Ovg0YWzvfxD7OHe7HY1RInU3yvvFKPldqMoUueaqUdPE1XJlub5gyBPC7NyedbOsT8y9XFw39eGyeRrPRZQO
	UC/b6pCJ/dnf8Vpr4cIyAikyLF7rmsU0RzRkkq2bZErCG6v5BI3thVu+ArYJwWsZmmR9VFQvhsf3Bvduaduzswy2LbYvGwpJF9M=
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 96.114.154.169
X-Mailman-Approved-At: Mon, 15 Aug 2016 09:21:59 -0400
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
X-List-Received-Date: Mon, 15 Aug 2016 02:44:26 -0000

Steve,

I'm not part of the mailing list and I only periodically check it.
However, I was wondering if your request is the same as the code request
that I made earlier this month
(http://lists.gnu.org/archive/html/grub-devel/2016-08/msg00018.html).
If not could you tell me how it's different?  If they're different, it
might be worthwhile to combine our efforts into a single code change.

Let me know what you think,
Nicholas Vinson

