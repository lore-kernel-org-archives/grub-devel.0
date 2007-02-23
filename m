Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HKNwW-0001Nk-Ih
	for mharc-grub-devel@gnu.org; Thu, 22 Feb 2007 19:05:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HKNwV-0001NX-CA
	for grub-devel@gnu.org; Thu, 22 Feb 2007 19:05:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HKNwT-0001NJ-PL
	for grub-devel@gnu.org; Thu, 22 Feb 2007 19:05:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HKNwT-0001NG-MH
	for grub-devel@gnu.org; Thu, 22 Feb 2007 19:05:41 -0500
Received: from mx21.sac.fedex.com ([199.81.218.126])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1HKNwS-00029b-Uf
	for grub-devel@gnu.org; Thu, 22 Feb 2007 19:05:41 -0500
Received: from inet10.prod.fedex.com (inet10.prod.fedex.com [199.81.10.231])
	by mx21.sac.fedex.com (8.13.8/8.13.8) with ESMTP id l1N05aYC083891
	for <grub-devel@gnu.org>; Thu, 22 Feb 2007 18:05:36 -0600 (CST)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by inet10.prod.fedex.com (8.12.11/8.12.11) with ESMTP id l1N05Xuu012844
	for <grub-devel@gnu.org>; Thu, 22 Feb 2007 18:05:34 -0600 (CST)
Received: from boston.corp.fedex.com (boston.corp.fedex.com [155.161.156.88])
	by indiana.corp.fedex.com (8.13.8/8.13.8) with ESMTP id
	l1N05W3J027050
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 23 Feb 2007 08:05:32 +0800
Date: Fri, 23 Feb 2007 08:05:17 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <9f50a7a00702181539h5fe1050y950cbf68fa7b8c5c@mail.gmail.com>
Message-ID: <Pine.LNX.4.64.0702230804080.13123@boston.corp.fedex.com>
References: <9f50a7a00702102327j239243a9k47a66ba5cc187e36@mail.gmail.com>
	<87odnzlczs.fsf@xs4all.nl>
	<9f50a7a00702171441y41550ed5pf9b0d754c39b3c9f@mail.gmail.com>
	<9f50a7a00702181539h5fe1050y950cbf68fa7b8c5c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-kernel: FreeBSD 6.x (1)
Subject: Re: grub config file reading is busted in CVS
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
X-List-Received-Date: Fri, 23 Feb 2007 00:05:43 -0000


On Sun, 18 Feb 2007, Jerone Young wrote:

> I've found the problem. It's from your patch commited in December.
> http://lists.gnu.org/archive/html/commit-grub/2006-12/msg00002.html
> http://cvs.savannah.gnu.org/viewcvs/grub2/normal/main.c?cvsroot=grub&r1=1.18&r2=1.19
>

The last CVS that works was prior to Dec 09 2006.

Jeff.



