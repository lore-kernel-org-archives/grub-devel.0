Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJZk5-0007Bp-1V
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2005 12:20:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJZk1-00078y-06
	for grub-devel@gnu.org; Thu, 07 Apr 2005 12:20:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJZk0-00075N-Ke
	for grub-devel@gnu.org; Thu, 07 Apr 2005 12:20:24 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJaA3-0004XR-GG
	for grub-devel@gnu.org; Thu, 07 Apr 2005 12:47:19 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 71D3EFF9F3F7
	for <grub-devel@gnu.org>; Thu,  7 Apr 2005 18:46:37 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	7 Apr 05 16:46:37 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 7 Apr 2005 18:46:36 +0200
User-Agent: KMail/1.7.1
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<200504071617.11721.okuji@enbug.org>
	<87oecqfyac.fsf@student.han.nl>
In-Reply-To: <87oecqfyac.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200504071846.37030.okuji@enbug.org>
Subject: Re: partition layouts - "root"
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
X-List-Received-Date: Thu, 07 Apr 2005 16:20:27 -0000

On Thursday 07 April 2005 04:37 pm, Marco Gerards wrote:
> Someone suggested bootdevice on IRC.  I like that one, while is not
> that generic.

I feel that it is too long to type.

> This should not be the case.  Not if both tab, ls, linux, etc work
> from pwd.  In that case you can cd somewhere and everything you use is
> in the current dir.  And there are relative (../foo) and absolute
> (/foo) paths.

The question is how to "ls" devices. For TAB, you could prefix '(' for 
completion. For "ls", "ls (" looks very strange for me.

Okuji

