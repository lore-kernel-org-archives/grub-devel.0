Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dl95P-00049Y-Dh
	for mharc-grub-devel@gnu.org; Wed, 22 Jun 2005 13:32:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dl95D-000462-RK
	for grub-devel@gnu.org; Wed, 22 Jun 2005 13:32:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dl94z-00040H-Mb
	for grub-devel@gnu.org; Wed, 22 Jun 2005 13:32:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dl94x-0003ny-Tl
	for grub-devel@gnu.org; Wed, 22 Jun 2005 13:32:00 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dl8r1-0002jn-EU
	for grub-devel@gnu.org; Wed, 22 Jun 2005 13:17:35 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D7371FF78295
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 19:14:19 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	22 Jun 05 17:14:19 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 22 Jun 2005 19:14:18 +0200
User-Agent: KMail/1.7.2
References: <20050621231410.GA26213@miracle>
	<200506221730.42997.okuji@enbug.org>
	<87r7eucqb0.fsf@student.han.nl>
In-Reply-To: <87r7eucqb0.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200506221914.18800.okuji@enbug.org>
Subject: Re: [patch] printf long format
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
X-List-Received-Date: Wed, 22 Jun 2005 17:32:17 -0000

On Wednesday 22 June 2005 18:24, Marco Gerards wrote:
> With --ignore-space-change you sometimes miss changes that were made
> on purpose.

OK, then how about --ignore-blank-lines?

Personally I do not care about including space changes in a patch. But if you 
really hate it, I believe that we should define a rule here, like always 
removing trailing spaces. Honestly speaking, I'd like to say, "Don't care too 
much".

Okuji


