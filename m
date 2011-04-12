Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9alJ-0001iK-M3
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 06:23:57 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46043)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9alC-0001hV-TF
	for grub-devel@gnu.org; Tue, 12 Apr 2011 06:23:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9alB-000245-Ln
	for grub-devel@gnu.org; Tue, 12 Apr 2011 06:23:50 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:58057)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9alB-00023x-Ev
	for grub-devel@gnu.org; Tue, 12 Apr 2011 06:23:49 -0400
Received: by gxk23 with SMTP id 23so3143816gxk.0
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 03:23:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=U2EJCtg3wSl7wvedJD1HXycdZw9v2keplEJuKpquffI=;
	b=p64ulPgPGkXWXoyhpG9yLS/8cuZ9zP7S49/aMVBfRnpkfGjMdu8av5i7M5hEs83HHh
	5IyYhS8MVpUQpoGF1yJ9irj8jVrATNWgcZgZ5Q84Vy3ONc27sc3y69dRz8H6Fuq91ABN
	jQF8w3TfpRaalfmEUVV/ANK4u/Q61kn1HTQM0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=OcZtSBeUpyWZI6sokq1lVWJlR8jTWHU0y9u5QPvwpNVdnW89vH4i1bS4OvF/O+De2E
	lCaym2V42WbpQstAJKNpbWKwjmuXK7IrsHlPorem10l8lkzE8g+GAg3arVPursa/0N/F
	yLSmrtxpVa8kTj5B8Qz2sMOipi6JQIYbyQvEg=
MIME-Version: 1.0
Received: by 10.150.170.19 with SMTP id s19mr623195ybe.67.1302603828335; Tue,
	12 Apr 2011 03:23:48 -0700 (PDT)
Received: by 10.151.38.14 with HTTP; Tue, 12 Apr 2011 03:23:48 -0700 (PDT)
In-Reply-To: <4DA418B5.3060406@gmail.com>
References: <BANLkTikbHARwjvxQr1PFntt1F6cFf6-ukg@mail.gmail.com>
	<4DA418B5.3060406@gmail.com>
Date: Tue, 12 Apr 2011 15:53:48 +0530
Message-ID: <BANLkTik6nen3rJqA-gGVzOa=JgSK+F_3Tw@mail.gmail.com>
Subject: Re: GRUB error "Cannot allocate protected mode pages"
From: Naresh Bhat <nareshgbhat@gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 10:23:57 -0000

Hi Vladimir,

Yes, I have tried and I will answer your question on another thread.
Please let me know which is that patch fixes the "error: Cannot
allocate protected mode pages." issue.


-- Thanks and Regards
"For things to change, we must change"
-Naresh Bhat


2011/4/12 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 12.04.2011 10:56, Naresh Bhat wrote:
>> Hi Vladimir,
>>
>> I was going through the discussion for the below error and I found
>> your comment http://www.mail-archive.com/grub-devel@gnu.org/msg15357.htm=
l
>>
>> "error: Cannot allocate protected mode pages."
> It's the relocator patch and it's already included upstream. Did you
> already sent me the output of debug=3Drelocator I requested?
>> Can you please give me the link to the patch which resolves the issue
>> ? Is it available in the following git tree
>> http://git.felk.cvut.cz/pub/git?p=3Dgrub2.git;a=3Dshortlog ? If so pleas=
e
>> let me know which is that patch
>>
>> -- Thanks and Regards
>> "For things to change, we must change"
>> -Naresh Bhat
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>

