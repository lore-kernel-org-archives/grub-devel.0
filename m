Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdndo-0004nD-OX
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 12:04:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdndn-0004mW-4N
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:03:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdndi-0004iS-9v
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:03:58 -0400
Received: from [199.232.76.173] (port=57978 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdndi-0004iL-1P
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:03:54 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55806)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1Mdndh-0005wo-6W
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:03:53 -0400
Received: from rv-out-0708.google.com ([209.85.198.250])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mdnde-0002zp-FO
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:03:50 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1806469rvb.6
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 09:03:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rQfqfdS3V1bq67Y1YwhHQ3sNHE9Yrwh+KnJAoSir2DI=;
	b=YGYyieLVL7B7YFcAPGeNo/ValcZrTJyjLHknXygrSvDRN84BOXKc7UfmWxwQCRW0zP
	tIDUTvDI9J9WJK+okUx76WPg/ADCL9ufEnzG78FbwOgqq7J4uX3x5CLUXQ7XcPwTS3X1
	r1wRoZ2/VMWmUpb4l3opxO6EgGc0IAldB3ZNg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wTLbOBhFPQlqLcgeIuJfn0pbpvSSmPEync3vpXpskoCjr9I91zgvMZoxYhHB34bJVf
	KpxenV9Ef04/cd9mx6q6rti7hB4+KfNl7j8ElGZ3rLVmV85qi3cY+k/SClz/es8XKn6e
	ZVviGA+pHfZ4MdNe0N7B2iymJNUBER0+6Tetc=
MIME-Version: 1.0
Received: by 10.141.48.3 with SMTP id a3mr3806071rvk.266.1250697828270; Wed, 
	19 Aug 2009 09:03:48 -0700 (PDT)
In-Reply-To: <a5d587fb0908190817m5f99058qb7ae19982541899@mail.gmail.com>
References: <ca0f59980908190205w3dbbe42eva9a13c6836663a8b@mail.gmail.com>
	<d7ead6de0908190245p111497d3j4edb5e108ffbb01f@mail.gmail.com>
	<a5d587fb0908190258j464d033t13791cdd5afa3847@mail.gmail.com>
	<d7ead6de0908190313n192b368dlc20f5e8fcf61b846@mail.gmail.com>
	<a5d587fb0908190334t5b62f415u2aaeae5851a71e82@mail.gmail.com>
	<ca0f59980908190722x4d7f521fxcaa6899d1b376d93@mail.gmail.com>
	<d7ead6de0908190730h7277ff5cv47fcdbe824eb802a@mail.gmail.com>
	<ca0f59980908190744j62242093j5ece275b43aab22a@mail.gmail.com>
	<a5d587fb0908190817m5f99058qb7ae19982541899@mail.gmail.com>
Date: Thu, 20 Aug 2009 00:03:48 +0800
Message-ID: <ca0f59980908190903y433886abp99ca811993eabeea@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [RFC] Redesign of the menu system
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
X-List-Received-Date: Wed, 19 Aug 2009 16:03:59 -0000

On Wed, Aug 19, 2009 at 11:17 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
> {} block syntax is also widely used and much easier to read and write
> by humans than XML+CSS.
>
> I do not see the reason for pushing XML/CSS everywhere. It's a
> compromise that does not quite work for neither of visual formatting,
> other media formatting, automatic parsing nor user readability.
>
> While you can add additional properties that make it specific enough
> for grub to know what to do (and drop things that grub would not use)
> it is no longer really XML/CSS and the familiarity could be even
> misleading.
>
> XML/CSS was created for the web but does not work even there because
> it is unclear, underspecified, and does not solve problems of media
> representation description that any decent menu system will want to
> solve.
>
> Given that using XML/CSS is contradicting your goal of extensibility.

Hi,

It's just a format to represent data, XML or not, as long as it does
the job, it's ok with me.

The basic requirement would be: component has a name, and various
number of attributes. Some component is container that have child
components.

Currently Colin use a format like this:

+ vbox {
   position = (10, 440)
   preferred_size = (620, 40)
   + label {
      text="Select an item with the arrow keys and press Enter to boot."
      font="lime Regular 11" color=#000
   }
   + label {
      text="Press:  'c' for command line; 't' to switch to non-graphical menu."
      font="lime Regular 11" color=#000
   }
}

If it's fine with others, I'd just stick to it.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


