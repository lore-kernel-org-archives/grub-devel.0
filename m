Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q6RMi-0004Cw-8q
	for mharc-grub-devel@gnu.org; Sun, 03 Apr 2011 13:45:32 -0400
Received: from [140.186.70.92] (port=41068 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q6RMg-0004Co-0w
	for grub-devel@gnu.org; Sun, 03 Apr 2011 13:45:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1Q6RMe-0004ti-VS
	for grub-devel@gnu.org; Sun, 03 Apr 2011 13:45:29 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:58190)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1Q6RMe-0004td-Qt
	for grub-devel@gnu.org; Sun, 03 Apr 2011 13:45:28 -0400
Received: by wyf19 with SMTP id 19so4862448wyf.0
	for <grub-devel@gnu.org>; Sun, 03 Apr 2011 10:45:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=b1tSfjq6CsbUJ8cYmrWy8IDWcPuBzQmEbWRVTF5tuTk=;
	b=lO7/j7/r8XpkHyEQXDhE7+vn2zJpZZE8+cbZ3TWbFOagOXtT3oJqNJOFuir/VFl/+Q
	EJAFUCvzfCKqivgsoxUQ/DXgpy+RptCbEsCxqWu3F+hAukEco7ixSIb8eO54cgpbiYGX
	2aFcnqiiEXgxf4urOos8FNwewoZxPNC8fF/Mg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=KCkgRCFyrMuigdATtXesb1QgUbcRguI3HX6ReqW1TFbbY+MoqnoljSpw4Z9abLZkWu
	AVFZpU1uBJce13xA0/a+b0WtWcyEIjPKVijqo1EMOx5KSlTLKRB2qnx2FK1tfBE1B7Qn
	bh/SFwOe/veTftkm+SzMV7AhNJCPLU48iUTvY=
MIME-Version: 1.0
Received: by 10.227.179.196 with SMTP id br4mr777613wbb.81.1301852727205; Sun,
	03 Apr 2011 10:45:27 -0700 (PDT)
Received: by 10.227.53.79 with HTTP; Sun, 3 Apr 2011 10:45:27 -0700 (PDT)
In-Reply-To: <4D973549.3000900@gmail.com>
References: <Pine.LNX.4.64.1101282233550.2966@boston.corp.fedex.com>
	<4D973549.3000900@gmail.com>
Date: Mon, 4 Apr 2011 01:45:27 +0800
Message-ID: <BANLkTimF0ciahq4UhZ+ZcyNheVRapyCnQQ@mail.gmail.com>
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 vga problem with [revno: 3054]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 03 Apr 2011 17:45:30 -0000

2011/4/2 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 28.01.2011 15:35, Jeff Chua wrote:
>>
>> It seems after revno: 3504 is applied, booting linux with
>> terminal_output gfxterm and background_image caused the screen to
>> hang. Reverting the patch solves the problem.
>>
> Colin Watson found a possible explanation and comitted the fix. Could
> you retest? (with gfxpayloadforcelfb=3Dy)

Vladimir,

Yes, that worked only with gfxpayloadforcelfb=3Dy.

Thanks,
Jeff.

