Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtkrX-0006Rn-Q2
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 11:47:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtkrV-0006RU-Va
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:47:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtkrV-0006RI-58
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:47:49 -0400
Received: from [199.232.76.173] (port=45572 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtkrU-0006RE-Ta
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:47:48 -0400
Received: from mail.nexedi.com ([91.121.25.85]:42170 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LtkrU-0003LK-GU
	for grub-devel@gnu.org; Tue, 14 Apr 2009 11:47:48 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 061383E0DC
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 17:47:47 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 15 Apr 2009 00:47:56 +0900
User-Agent: KMail/1.9.10
References: <ca0f59980904110749k5234347ft60733723afffb11a@mail.gmail.com>
In-Reply-To: <ca0f59980904110749k5234347ft60733723afffb11a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904150047.56323.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Split #1: auto generate handler.lst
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
X-List-Received-Date: Tue, 14 Apr 2009 15:47:50 -0000

On Saturday 11 April 2009 23:49:03 Bean wrote:
> Hi,
>
> This patch generate handler.lst using the register functions. In
> normal.mod, it reads handler.lst and register commands like:
>
> terminal_output.gfxterm
> ...
>
> It also rename static function get_line in normal/main.c to
> grub_file_getline.

Very good. Please check it in.

Thanks,
Okuji


