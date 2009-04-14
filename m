Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtkdL-0008NV-8e
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 11:33:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtkdI-0008N9-TB
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:33:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtkdH-0008Mx-Ee
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:33:07 -0400
Received: from [199.232.76.173] (port=48574 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtkdH-0008Mu-8P
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:33:07 -0400
Received: from mail.nexedi.com ([91.121.25.85]:59487 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LtkdG-0001KD-UJ
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:33:07 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id A418A3D9EF
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 17:33:03 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 15 Apr 2009 00:33:12 +0900
User-Agent: KMail/1.9.10
References: <ca0f59980904070731q619d324fg5a3b50880fc3734e@mail.gmail.com>
	<20090413142732.GF12170@thorin>
In-Reply-To: <20090413142732.GF12170@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904150033.12689.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] LUA script engine for grub2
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
X-List-Received-Date: Tue, 14 Apr 2009 15:33:09 -0000

On Monday 13 April 2009 23:27:32 Robert Millan wrote:
> On Tue, Apr 07, 2009 at 10:31:44PM +0800, Bean wrote:
> > Hi,
> >
> > This patch integrate the LUA script engine to grub2.
>
> Hi,
>
> I don't have any opinion for or against using LUA, but note that we need
> approval from Marco or Okuji before we can integrate external code.

As long as LUA does not become the first citizen in GRUB (i.e. not essential 
in using GRUB), no problem.

Regards,
Okuji


