Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2Gxt-0006Tp-Fq
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2009 00:13:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2Gxs-0006TP-AA
	for grub-devel@gnu.org; Mon, 26 Oct 2009 00:13:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2Gxn-0006RN-Fk
	for grub-devel@gnu.org; Mon, 26 Oct 2009 00:13:51 -0400
Received: from [199.232.76.173] (port=44624 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2Gxn-0006RI-7d
	for grub-devel@gnu.org; Mon, 26 Oct 2009 00:13:47 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:43363)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N2Gxm-0005LZ-UP
	for grub-devel@gnu.org; Mon, 26 Oct 2009 00:13:47 -0400
Received: by pwj10 with SMTP id 10so3112599pwj.26
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 21:13:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Pe5kx5gcvV9Lmxv8NPwWM6wda9FLbkW+ogEjsR7zbEQ=;
	b=IQsdwuzFW56zYJuerXCFzWmmwXIaW7KtATIsPVyNaOj8ufpihopl2DqUTbm26VI7Su
	RGIwY69yKEqWsLQt9JkL2GmgHh6xMWGKpZ3icgPXxr3TpofbzPt5LpdEDbDQk4+SOpCO
	/IqkraRuWXjW2ZdYSFbFUjckON4W1F6SZAPzo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=TFRmAJ2ry1QcPeZ4GvactwUiPXmejmXq7a2HlsrsLqv5mdG2O4KNzyFs/xZWT/3+AT
	A49glH+f2Wcx1E49xv18NFo8Nhd4xB1hg4Y/qiT4wOLDgGEo3dmA5/4fEnvfRRbV3gLq
	hUyCWz9nRagLkROowoRJKnhL3d4Mqw4DMyfiw=
MIME-Version: 1.0
Received: by 10.141.41.21 with SMTP id t21mr2043339rvj.93.1256530426105; Sun, 
	25 Oct 2009 21:13:46 -0700 (PDT)
In-Reply-To: <4AE4C13A.3000202@gmail.com>
References: <ca0f59980910251400g5b308f8akb97997fc9edd1dc5@mail.gmail.com>
	<4AE4C13A.3000202@gmail.com>
Date: Mon, 26 Oct 2009 12:13:46 +0800
Message-ID: <ca0f59980910252113q1e9a4858w7d8f604819e224f9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: My personal repository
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
X-List-Received-Date: Mon, 26 Oct 2009 04:13:52 -0000

On Mon, Oct 26, 2009 at 5:20 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Bean wrote:
>> Hi,
>>
>> I have switched from git to bzr, the repository is moved from github
>> to launchpad:
>>
>> https://launchpad.net/burg
>>
>>
> Hello.Would you consider using bzr.sv.gnu.org rather than launchpad for
> this? This would make collaboration easier. In fact I'm interested in
> merging your changes that are usable into experimental

Hi,

I choose launchpad as it supports to build ppa binary package. bzr can
pull code from different domain so launchpad should be no different
than savannah.

-- 
Bean

My repository: https://launchpad.net/burg


