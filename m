Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GW8cA-0002w6-QF
	for mharc-grub-devel@gnu.org; Sat, 07 Oct 2006 05:37:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GW8c7-0002mH-Ez
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:36:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GW8c4-0002ZW-7f
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:36:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GW8c4-0002Z5-1x
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:36:56 -0400
Received: from [64.233.182.189] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GW8j8-0004Cp-Fj
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:44:14 -0400
Received: by nf-out-0910.google.com with SMTP id x4so74792nfb
	for <grub-devel@gnu.org>; Sat, 07 Oct 2006 02:36:51 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=s48UfL/r7Xuj+lez1dHLVHOh0UwjS+82N8xm7rGf49zuvzrWoZn80i/dKXTJrNIV/wxXhIbLsmdTHzSQCDaNd1+tmDmTuZCgCEEEvmeGM1MLGNYvV+j7O0YMiebGhsMj2ziu0EFqPnvSyKHoN855N5ipY8stSuwGFWOTCvWWyNA=
Received: by 10.78.202.19 with SMTP id z19mr2608803huf;
	Sat, 07 Oct 2006 02:36:51 -0700 (PDT)
Received: by 10.78.128.1 with HTTP; Sat, 7 Oct 2006 02:36:51 -0700 (PDT)
Message-ID: <67d53e40610070236r4e9d0aaejfdf6626ca26f388@mail.gmail.com>
Date: Sat, 7 Oct 2006 12:36:51 +0300
From: "Markus Laire" <malaire@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87fye11dzy.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <67d53e40610061018k71d83bcw5f45f770e36aac87@mail.gmail.com>
	<87fye11dzy.fsf@xs4all.nl>
Subject: Re: Scripting - write to HD support?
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
X-List-Received-Date: Sat, 07 Oct 2006 09:37:00 -0000

On 10/6/06, Marco Gerards <mgerards@xs4all.nl> wrote:
> But still, it is something we have to be extremely careful with.  And
> a more important question is: Why do you want this, do you have
> specific uses for such feature in mind?  I can think of things like
> fallback, etc.

Ability to edit the grub-menus and then save the result to HD from
within grub would be nice.

This could be done by creating the menus based on the saved data, and
then giving the ability to change that data.

Also the ability to edit the actual scripts which generate the menus
(and to save that result) would be nice.

-- 
Markus Laire


