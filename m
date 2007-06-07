Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwMgP-0008U1-No
	for mharc-grub-devel@gnu.org; Thu, 07 Jun 2007 14:26:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwMgO-0008QD-3U
	for grub-devel@gnu.org; Thu, 07 Jun 2007 14:26:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwMgL-0008Jn-U4
	for grub-devel@gnu.org; Thu, 07 Jun 2007 14:26:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HwMgL-0008JZ-Qq
	for grub-devel@gnu.org; Thu, 07 Jun 2007 14:26:01 -0400
Received: from ik-out-1112.google.com ([66.249.90.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HwMgL-000723-Ee
	for grub-devel@gnu.org; Thu, 07 Jun 2007 14:26:01 -0400
Received: by ik-out-1112.google.com with SMTP id c29so680170ika
	for <grub-devel@gnu.org>; Thu, 07 Jun 2007 11:25:59 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=fC8hul+HhSpbToqDMaf2QA78HvHHnJMY/FzIbEge6zflRpoJyY12zYKOtTNd1Oejx9M3k0MZIDIp+IF8yMoBf2VFhB4Fa5mYaC6xtSSCgrjgQhBKMXJ7/bXQIeE7BnMaLx5Cp8e/CQ/77JnuujV8z7oWbnkwmV8LkAdo0qPT990=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=GIVhvsFgF2cDmjvACCSi9dYgNsItcZ+t8axeGvuVqDBKFncLPpYFSuknAZozze4JghuQkrztM3QNlJpzL2ZmiVU9XeN/bjWiaAJl4xLz8G4Ygy4qAd/cK3qcAD6g3XUkdB6i0DawWzObn1rN2xmr3uQXvBeQt8ksvnn2qK0xRck=
Received: by 10.78.118.5 with SMTP id q5mr871005huc.1181240759355;
	Thu, 07 Jun 2007 11:25:59 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Thu, 7 Jun 2007 11:25:59 -0700 (PDT)
Message-ID: <8c0c43de0706071125y5b52c221ga3d423de823c82d5@mail.gmail.com>
Date: Thu, 7 Jun 2007 14:25:59 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <46659E30.90808@raulete.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200706041604.l54G4p0v029961@correoredir01.dinaserver.com>
	<46659E30.90808@raulete.net>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: GSoC: CD-ROM booting options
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
X-List-Received-Date: Thu, 07 Jun 2007 18:26:04 -0000

On 05/06/07, adrian15 <adrian15@raulete.net> wrote:
> GRUB 2 needs to support both cases, but I prefer to see something not
> present in GRUB Legacy implemented in GRUB 2 first.

Good point... In any case there's some commonality between the two
cases and for now I'm working to see if I can read some ElTorito data
structures from a bootable CD... Which brings me to the question:

Is it possible to call int 13h functions from a GRUB2 module? If yes,
what is the (preferred?) way to do it?


Thanks in advance!

-- 
Alex Roman <alex.roman@gmail.com>


