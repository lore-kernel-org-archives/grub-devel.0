Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FVv2q-0001xe-GZ
	for mharc-grub-devel@gnu.org; Tue, 18 Apr 2006 14:35:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FVv2p-0001xS-Ri
	for grub-devel@gnu.org; Tue, 18 Apr 2006 14:35:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FVv2n-0001x8-Ea
	for grub-devel@gnu.org; Tue, 18 Apr 2006 14:35:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FVv2n-0001x5-9g
	for grub-devel@gnu.org; Tue, 18 Apr 2006 14:35:21 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FVv3j-0005HH-49
	for grub-devel@gnu.org; Tue, 18 Apr 2006 14:36:19 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id D3C563C00628E
	for <grub-devel@gnu.org>; Tue, 18 Apr 2006 21:51:17 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A22EC3C00628A
	for <grub-devel@gnu.org>; Tue, 18 Apr 2006 21:51:17 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 18 Apr 2006 20:35:34 +0200
User-Agent: KMail/1.8.2
References: <200604180832.42502.okuji@enbug.org> <877j5n11g7.fsf@xs4all.nl>
In-Reply-To: <877j5n11g7.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200604182035.35361.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.055241, version=0.17.2
Subject: Re: initial commit for EFI platforms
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
X-List-Received-Date: Tue, 18 Apr 2006 18:35:24 -0000

On Tuesday 18 April 2006 15:02, Marco Gerards wrote:
> Have you thought already how to share this support with the IA64,
> which also uses EFI?  It might be very easy to add IA64 later on if
> the code was written carefully.

Yes and no. Please look at my code... At least I am aware of the file 
organization, but grub-mkimage is completely ad hoc for i386. For me it is 
more important to get a port working first. IMO, someone who has experience 
on IA-64 needs to help me, since I have no access to such a machine.

Okuji


