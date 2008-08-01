Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOmB8-0006Bt-5z
	for mharc-grub-devel@gnu.org; Fri, 01 Aug 2008 00:23:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOmB6-0006Aa-Iu
	for grub-devel@gnu.org; Fri, 01 Aug 2008 00:23:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOmB4-00068f-FT
	for grub-devel@gnu.org; Fri, 01 Aug 2008 00:23:43 -0400
Received: from [199.232.76.173] (port=35465 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOmB4-00068W-9n
	for grub-devel@gnu.org; Fri, 01 Aug 2008 00:23:42 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:53844)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KOmB4-0005NV-09
	for grub-devel@gnu.org; Fri, 01 Aug 2008 00:23:42 -0400
Received: by ti-out-0910.google.com with SMTP id u5so206287tia.10
	for <grub-devel@gnu.org>; Thu, 31 Jul 2008 21:23:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=UPhcTic5KoyF0CjkUuFf9ibHZaROzQmYxaPuXPR0F+I=;
	b=wwZ8acEX1irQDFHl0q2svWNERwwuwoyFltkW6wamqDHGQHNIiIOBBbLV6ZXW9YKE0C
	kp3GzZaZLbKlj5QVTc74k6JBNk/iCJaqOBhGU/DlawzKknmSLR4dbu2wC/P0ln2QqOLi
	X/QhWcQbdUVGCJosagZfZ154ASluVwgehwvAU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=kvOLGWFE5QLSG0u1aqRdV6CTEJnubYZWLCANH1gP0ZXcx8ZxF5qiPNa3YquUGy9bjJ
	X1P/a8IyjpmZuxe2sUdqWVPdrTS5eZ40+D7iQi1V5wu0r8QQ615eKV/3EE0zZhOVRJVp
	se21RNFc3ExgCd+PQyOn70dKsz+iNgLATupQs=
Received: by 10.110.69.5 with SMTP id r5mr8587607tia.17.1217564620221;
	Thu, 31 Jul 2008 21:23:40 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 31 Jul 2008 21:23:40 -0700 (PDT)
Message-ID: <ca0f59980807312123t1c1093b3t1a5839b8b533c925@mail.gmail.com>
Date: Fri, 1 Aug 2008 12:23:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <g6tj0h$aa7$2@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <g6tj0h$aa7$2@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: slight oddity in script parser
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
X-List-Received-Date: Fri, 01 Aug 2008 04:23:44 -0000

On Fri, Aug 1, 2008 at 7:48 AM, Patrick Georgi <patrick@georgi-clan.de> wrote:
> Hi,
>
> I forgot this, so sorry for the separate mail:
> Currently, the parser expects comments to start at the beginning of the
> line, so "ls /foo # necessary because of baz" doesn't work properly
>
> I think a good scenario would be to have comments start either on "#" at
> pos0, or on " #". This way, ls /foo#bar continues to work.
>
> Also, currently the following is a single comment, which is an unusual
> feature:
> # this comment starts here\
> and continues on this line

Hi,

Actually, # and \ is handled in the read line function, it can't
handle complicated situation.

-- 
Bean


