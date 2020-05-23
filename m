Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jcREJ-0004gU-Os
	for mharc-grub-devel@gnu.org; Sat, 23 May 2020 06:18:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43240)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jcREI-0004f3-Tk
 for grub-devel@gnu.org; Sat, 23 May 2020 06:18:10 -0400
Received: from relay01.mx.bawue.net ([193.7.176.67]:58158 helo=smtp.bawue.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jcREI-00081X-4U
 for grub-devel@gnu.org; Sat, 23 May 2020 06:18:10 -0400
Received: from n-dimensional.de (p5b17584c.dip0.t-ipconnect.de [91.23.88.76])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id 56037222C8
 for <grub-devel@gnu.org>; Sat, 23 May 2020 12:17:32 +0200 (CEST)
Date: Sat, 23 May 2020 12:17:31 +0200
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Subject: Multiboot 2 Header Tags: How many and in what sequence?
Message-ID: <20200523121731.73e26c38@n-dimensional.de>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; x86_64-redhat-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.75
 (90A0ABD) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.67; envelope-from=hun@n-dimensional.de;
 helo=smtp.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/23 06:17:28
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 23 May 2020 10:18:11 -0000

The Multiboot2 specification specifies a number of header tags which an
OS image can define and which the bootloader needs to parse.

However, the spec does not mention in which order an OS image should
contain MB2 header tags:

  * Ascending numerical order of the 'type' value? (This could only
    happen if you discount the type=0 termination tag.)

  * The order from the specification?

  * No order at all?

Also, there is no mention of whether MB2 header tags are permitted to
appear multiple times in the OS image. Reasonable use cases could be:

  * Two Information Request tags, one with the values the OS image
    absolutely requires which has the optional bit cleared, and one
    with values the OS image would like to know but does not really
    need and which does have the optional bit set.

  * Multiple "framebuffer tags" requesting multiple graphics modes in
    e.g. descending order or preference.

Does anyone have any insights into this?

Uli

