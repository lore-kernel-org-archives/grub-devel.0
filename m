Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GCxu3-0003dN-0F
	for mharc-grub-devel@gnu.org; Tue, 15 Aug 2006 08:20:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GCxu1-0003dI-M6
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:20:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GCxtx-0003d6-Tr
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:20:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GCxtx-0003d3-PU
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:20:09 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GCxzz-0007Ph-Mv
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:26:23 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id CB5C73C79B02D
	for <grub-devel@gnu.org>; Tue, 15 Aug 2006 16:27:38 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 6DE2F3C79AFEE
	for <grub-devel@gnu.org>; Tue, 15 Aug 2006 16:27:38 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Aug 2006 14:20:03 +0200
User-Agent: KMail/1.8.2
References: <87mzaahr96.fsf@night.trouble.net>
In-Reply-To: <87mzaahr96.fsf@night.trouble.net>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200608151420.04338.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499476, version=0.17.2
Subject: Re: [PATCH] Let GCC generate deps with -MD.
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
X-List-Received-Date: Tue, 15 Aug 2006 12:20:13 -0000

On Saturday 12 August 2006 18:07, Johan Rydberg wrote:
> Instead of generating the dependencies separately it can be done the
> first time a file is compiled, with the -MD option to GCC.

That sounds good to me.

Thanks,
Okuji


