Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DIgNp-0005qF-7j
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2005 01:13:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DIgNn-0005q5-KS
	for grub-devel@gnu.org; Tue, 05 Apr 2005 01:13:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DIgNl-0005pX-GV
	for grub-devel@gnu.org; Tue, 05 Apr 2005 01:13:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DIgNl-0005or-B2
	for grub-devel@gnu.org; Tue, 05 Apr 2005 01:13:45 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DIgob-0004LF-Vw
	for grub-devel@gnu.org; Tue, 05 Apr 2005 01:41:30 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2128EFF306FC
	for <grub-devel@gnu.org>; Tue,  5 Apr 2005 07:41:19 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	5 Apr 05 05:41:18 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 5 Apr 2005 07:41:17 +0200
User-Agent: KMail/1.7.1
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
In-Reply-To: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200504050741.17929.okuji@enbug.org>
Subject: Re: partition layouts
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
X-List-Received-Date: Tue, 05 Apr 2005 05:13:48 -0000

On Tuesday 05 April 2005 02:38 am, Hollis Blanchard wrote:
> Can we have a shortcut to avoid specifying that "(hd,7)/" part
> repeatedly? I think that was the "root" command in GRUB Legacy, which
> was replaced by the "prefix" environment variable? But as I mentioned,
> "prefix" doesn't have the meaning we're looking for here...

root is not a command but a variable in GRUB 2.

Okuji


