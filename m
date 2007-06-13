Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HyXsk-0004Mh-0N
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2007 14:47:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HyXsh-0004Fq-LU
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:47:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HyXsg-0004Bx-9O
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:47:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HyXsf-0004Bj-TD
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:47:45 -0400
Received: from wr-out-0506.google.com ([64.233.184.236])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HyXsf-000814-IQ
	for grub-devel@gnu.org; Wed, 13 Jun 2007 14:47:45 -0400
Received: by wr-out-0506.google.com with SMTP id 55so238118wri
	for <grub-devel@gnu.org>; Wed, 13 Jun 2007 11:47:44 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=JSyI6u1CIeJgXbB9QdRXKarkHVJnN7WXqN1IjLJHVsswhqUXETCYjL7vfLczmokJMTjvsP9Tt9ewoyDA/KPOSCTtuX7iEp2I9YU+1HcL4pXxEcC/M7PDQMzrf5NzErn4Ct2E76daAFDZ6Df3lzisqKKU4cAEp041yMIttBv6gyk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=SuXqET15eJbMsdvwrXs//kZ+DVCUcZdFZevyrX+9lJsjmA2mBXFtnST0INjm5jWtRrwaGCeLL6lSKkNadyX9le44lcjiLomHVRb6V0aQqP0X1onQM9V/YLK6sl6u+GjTvf30MUeajDepcxkTEv9VCy+yl4Om6bBHmdpqWsLLTSo=
Received: by 10.78.147.6 with SMTP id u6mr346383hud.1181760463770;
	Wed, 13 Jun 2007 11:47:43 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Wed, 13 Jun 2007 11:47:43 -0700 (PDT)
Message-ID: <8c0c43de0706131147k46c4c729h3fd452cd548541e0@mail.gmail.com>
Date: Wed, 13 Jun 2007 14:47:43 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070613183348.GA646@ws3.vdp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
	<20070613183348.GA646@ws3.vdp.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: QEMU and ElTorito and EDD 3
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
X-List-Received-Date: Wed, 13 Jun 2007 18:47:48 -0000

On 13/06/07, Bean <bean123@126.com> wrote:
> I think the bios service is not reliable, the best way to access cdrom is to use ATAPI command directly.

That is the second stage of my project... the first stage is to make
this work using BIOS Int 13h which will be useful since it provides
compatibility with many CD-ROM types, not only ATAPI (i.e. SCSI, USB,
whatever the BIOS supports) :)


-- 
Alex Roman <alex.roman@gmail.com>


