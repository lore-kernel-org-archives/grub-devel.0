Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQje6-0007Xl-BR
	for mharc-grub-devel@gnu.org; Fri, 22 Sep 2006 07:56:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQje5-0007Ul-9S
	for grub-devel@gnu.org; Fri, 22 Sep 2006 07:56:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQje4-0007SD-9v
	for grub-devel@gnu.org; Fri, 22 Sep 2006 07:56:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQje4-0007S1-6N
	for grub-devel@gnu.org; Fri, 22 Sep 2006 07:56:40 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GQjhn-0006UG-9v
	for grub-devel@gnu.org; Fri, 22 Sep 2006 08:00:31 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 36F423CBF644B
	for <grub-devel@gnu.org>; Fri, 22 Sep 2006 16:18:35 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id B093A3CBF6404
	for <grub-devel@gnu.org>; Fri, 22 Sep 2006 16:18:34 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 22 Sep 2006 13:55:54 +0200
User-Agent: KMail/1.8.2
References: <20060917203924.GA3073@khazad.dyndns.org>
	<20060922064410.GA28126@khazad.dyndns.org>
	<20060922064910.GA28293@khazad.dyndns.org>
In-Reply-To: <20060922064910.GA28293@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200609221355.55053.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.473010, version=0.17.2
Subject: Re: [PATCH] don't abort with error if realpath fails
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
X-List-Received-Date: Fri, 22 Sep 2006 11:56:41 -0000

On Friday 22 September 2006 08:49, Robert Millan wrote:
> (Besides, this code is only enabled on GNU/Linux.  I think this shows that
> the intention when writing it wasn't error-sensitivity)

Wrong. The code was written only for GNU/Linux. That's it. I didn't bother 
myself with porting the installer.

Okuji


