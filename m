Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DzyxZ-0006FG-Di
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2005 11:45:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DzyxY-0006Dy-1V
	for grub-devel@gnu.org; Tue, 02 Aug 2005 11:45:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DzyxW-0006C5-8f
	for grub-devel@gnu.org; Tue, 02 Aug 2005 11:45:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DzywE-0005ke-IF
	for grub-devel@gnu.org; Tue, 02 Aug 2005 11:44:18 -0400
Received: from [64.233.170.192] (helo=rproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dzz0h-00059W-HB
	for grub-devel@gnu.org; Tue, 02 Aug 2005 11:48:55 -0400
Received: by rproxy.gmail.com with SMTP id c16so1724126rne
	for <grub-devel@gnu.org>; Tue, 02 Aug 2005 08:36:08 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:disposition-notification-to:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=NJjj8ObkBUzfmIdOlKzQnQCFDpLCMZp6IjK5e7tmZjfs7tO8Gj1prY+j5m71ENpkk7kuBVKTEMyfBasuxs1OrzsF51spjoXLWuZjC9vkBwOAG+JBADohwPZSaNN87BzLWaCTuZmVaEnwWqL1qD/E/kU0x20nTAt+K3rEN0awOXQ=
Received: by 10.38.12.25 with SMTP id 25mr1640048rnl;
	Tue, 02 Aug 2005 08:36:08 -0700 (PDT)
Received: from ?192.168.1.100? ([62.203.2.41])
	by mx.gmail.com with ESMTP id 63sm335972rna.2005.08.02.08.36.08;
	Tue, 02 Aug 2005 08:36:08 -0700 (PDT)
Message-ID: <42EF92E6.4060805@gmail.com>
Date: Tue, 02 Aug 2005 17:36:06 +0200
From: Vladimir Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.2-1.3.2 (X11/20050324)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42EF862F.1080306@inma.ucl.ac.be>
In-Reply-To: <42EF862F.1080306@inma.ucl.ac.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: doc on memory management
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
X-List-Received-Date: Tue, 02 Aug 2005 15:45:40 -0000

You made an error in grub_memalign prototype:
it's
void *grub_memalign (grub_size_t align, grub_size_t size);
Not:
void grub_memalign (grub_size_t align, grub_size_t size);
                                                                        
               Vladimir


