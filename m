Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D1BAw-0002SH-MM
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2005 17:28:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D1BAt-0002R8-Pg
	for grub-devel@gnu.org; Tue, 15 Feb 2005 17:28:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D1BAr-0002QP-T6
	for grub-devel@gnu.org; Tue, 15 Feb 2005 17:28:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D1BAr-0002Q1-LI
	for grub-devel@gnu.org; Tue, 15 Feb 2005 17:28:05 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D1AxJ-0000HW-Vv
	for grub-devel@gnu.org; Tue, 15 Feb 2005 17:14:06 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 7F96EFEA0E01
	for <grub-devel@gnu.org>; Tue, 15 Feb 2005 23:14:05 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	15 Feb 05 22:14:04 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Feb 2005 23:15:15 +0100
User-Agent: KMail/1.7.1
References: <200502142225.36773.okuji@enbug.org>
	<09a61244caf6be3a0605896e921f1c8b@penguinppc.org>
In-Reply-To: <09a61244caf6be3a0605896e921f1c8b@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200502152315.15634.okuji@enbug.org>
Subject: Re: some design issues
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
X-List-Received-Date: Tue, 15 Feb 2005 22:28:08 -0000

On Tuesday 15 February 2005 17:24, Hollis Blanchard wrote:
> I haven't looked into the code in detail here, but I'd lean towards
> 2. Otherwise, *only* commands will be able to change the menu, and we
> may need other code to have that option in the future. (I have no
> specific ideas here, but just want to keep options open.)

That sounds a good argument. I will follow this way.

Okuji


