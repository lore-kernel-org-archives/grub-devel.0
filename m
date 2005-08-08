Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2H2h-0006db-Ux
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 19:28:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2H2b-0006Z2-2A
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:28:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2H2V-0006Vc-MW
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:28:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2H2T-0006Ta-Lo
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:28:13 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2H8U-0003ld-Hj
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:34:26 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A4F96FFC1FE0
	for <grub-devel@gnu.org>; Tue,  9 Aug 2005 01:20:11 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	8 Aug 05 23:20:07 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 9 Aug 2005 01:19:14 +0200
User-Agent: KMail/1.7.2
References: <20050808222748.B0FC14BEAD@ws1-1.us4.outblaze.com>
In-Reply-To: <20050808222748.B0FC14BEAD@ws1-1.us4.outblaze.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508090119.14896.okuji@enbug.org>
Subject: Re: [PATCH] x86_64 compiling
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
X-List-Received-Date: Mon, 08 Aug 2005 23:28:22 -0000

On Tuesday 09 August 2005 00:27, Ruslan Nikolaev wrote:
> Hi all! I recently made patch for x86_64 compiling support. It seems to
> be working (I've tested it with chain loading). Please note that CC_ARCH
> is keeped just for passing it to BUILD_CC because CC is overrided for
> amd64. Also it creates links to i386 specific headers and config files
> during configuring.

Your mailer broke the patch. Can you resend it?

Okuji


