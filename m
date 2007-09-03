Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ISIXX-0004yZ-Rs
	for mharc-grub-devel@gnu.org; Mon, 03 Sep 2007 16:28:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ISIXX-0004yI-2K
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:28:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ISIXW-0004xt-IE
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:28:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ISIXW-0004xi-4W
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:28:54 -0400
Received: from ns39764.ovh.net ([91.121.25.85] helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1ISIXV-0004jc-G6
	for grub-devel@gnu.org; Mon, 03 Sep 2007 16:28:53 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by kotoba.storever.com (Postfix) with ESMTP id 5E5923EBEA;
	Mon,  3 Sep 2007 22:29:26 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Mon, 3 Sep 2007 22:28:51 +0200
User-Agent: KMail/1.9.4
References: <000001c77b6e$401d27a0$030010ac@ozeki>
In-Reply-To: <000001c77b6e$401d27a0$030010ac@ozeki>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200709032228.51911.okuji@enbug.org>
X-Detected-Kernel: Linux 2.6 (newer, 3)
Cc: Hitoshi Ozeki <h-ozeki@ck2.so-net.ne.jp>
Subject: Re: The memory allocated by the 'grub_parser_split_cmdline()' is
	leaked.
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
X-List-Received-Date: Mon, 03 Sep 2007 20:28:55 -0000

On Tuesday 10 April 2007 14:46, Hitoshi Ozeki wrote:
> And this code is called from 'grub_normal_do_completion ()' and
> 'grub_enter_rescue_mode ()'. But I cannot find the codes release
> its memory. Maybe leaks it.

Fixed. Thank you.

Okuji


