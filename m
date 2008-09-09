Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KcrRh-00056G-1C
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 20:51:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KcrRf-00054y-Df
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:51:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KcrRf-00054f-06
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:51:03 -0400
Received: from [199.232.76.173] (port=39405 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KcrRe-00054Y-LN
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:51:02 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:5850)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1KcrRc-0004dJ-Qn
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:51:01 -0400
Received: by fg-out-1718.google.com with SMTP id l26so1600132fgb.30
	for <grub-devel@gnu.org>; Mon, 08 Sep 2008 17:50:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type
	:content-transfer-encoding;
	bh=vYcvYpmvAKqAaNOi1d3FU7cKEQwWUuCws/CMOSmZwvQ=;
	b=raMUyOFQ/j5uD6eZfy3MkSdIwK6gB9zVpC72AGNSSv414iGEZ3OEg6zbXfpTuRaxZj
	X5MA6+yFIB7jX7WXfDYleCVDV4FB+LXm0UaJihuVHKfMdjhp6U05T+cS46QQYdKu2KSg
	02LnboP7YNMyQPuARes5oeErl8ChIyk96E6BM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type:content-transfer-encoding;
	b=pF3C9eYw3KjJJ1dN5rtOrVKOav+s6lNtiIYxqF/QxikSlECqWTf4TOcapB5CW2g8pk
	ynG6WFdP0ID9TLfa6N7H/59be4wym0kobWzVrWsTjOu6Ck3Cr/2hR/sIlp0sJbDXZKTo
	YB/U5xq/viyZCQ4ROrYN9hmBIzG45f3OZn95M=
Received: by 10.86.33.19 with SMTP id g19mr11835776fgg.13.1220921459856;
	Mon, 08 Sep 2008 17:50:59 -0700 (PDT)
Received: from ?192.168.1.15? ( [83.77.151.64])
	by mx.google.com with ESMTPS id l19sm5170426fgb.7.2008.09.08.17.50.58
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 08 Sep 2008 17:50:58 -0700 (PDT)
Message-ID: <48C5C870.5050709@gmail.com>
Date: Tue, 09 Sep 2008 02:50:56 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [BUG] Build system broken with i386.rmk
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
X-List-Received-Date: Tue, 09 Sep 2008 00:51:03 -0000

Hello. I had conflicts in .mk files after "svn up" so I removed all the
.mk. common.mk and i386-pc.mk were regenerated correctly but not i386.mk
$ make
conf/i386-pc.mk:3394: conf/i386.mk: No such file or directory
make: *** No rule to make target `conf/i386.mk'.  Stop.
Can someone familiar with build system fix this?

Vladimir 'phcoder' Serbinenko


