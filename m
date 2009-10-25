Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2AWW-0004jB-Lt
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2009 17:21:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2AWU-0004io-4W
	for grub-devel@gnu.org; Sun, 25 Oct 2009 17:21:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2AWO-0004i0-S3
	for grub-devel@gnu.org; Sun, 25 Oct 2009 17:21:09 -0400
Received: from [199.232.76.173] (port=47829 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2AWO-0004hx-L2
	for grub-devel@gnu.org; Sun, 25 Oct 2009 17:21:04 -0400
Received: from mail-ew0-f228.google.com ([209.85.219.228]:48890)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N2AWO-0002ql-9b
	for grub-devel@gnu.org; Sun, 25 Oct 2009 17:21:04 -0400
Received: by ewy28 with SMTP id 28so4573122ewy.42
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 14:21:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=n1pCKaW12a/ikd/MFF1YsJhlixY37vLNj+o638OUTfo=;
	b=ACvD3fza8hxXHWP8D6XWCqZ7H3q8oOKOQui+cbrerRyPNeOtALA0nsB3riFUwZSQMy
	To5ixPktIiMRhdpxXA00WgiikNpI/9SBEfXKHG3ThmuWwhn25rhzMxIj/l8fk1yTK9OB
	HJYsPMo4nQTvYfHFn+AW0evmhI2ojNZejF11M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=BCM1ASLpd0qJxKsecI29vzT6dUTjpAzqrJ5NKRUAULzQvDzTA+6ZK0rwGuy5JdRRA8
	v66Ffo+ai/H9dGT+WflGsFmEJHDNi2iz3QyIId+1cXXJj7snhCsBMesp98Kcg5irP7Ux
	mzZ3Dk4tVYb462FLvYjE4LMIZRG7n42LC4dn8=
Received: by 10.211.159.19 with SMTP id l19mr2452842ebo.43.1256505662722;
	Sun, 25 Oct 2009 14:21:02 -0700 (PDT)
Received: from debian.bg45.phnet (gprs13.swisscom-mobile.ch [193.247.250.13])
	by mx.google.com with ESMTPS id 10sm466399eyd.0.2009.10.25.14.21.01
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 25 Oct 2009 14:21:02 -0700 (PDT)
Message-ID: <4AE4C13A.3000202@gmail.com>
Date: Sun, 25 Oct 2009 22:20:58 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980910251400g5b308f8akb97997fc9edd1dc5@mail.gmail.com>
In-Reply-To: <ca0f59980910251400g5b308f8akb97997fc9edd1dc5@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Sun, 25 Oct 2009 21:21:10 -0000

Bean wrote:
> Hi,
>
> I have switched from git to bzr, the repository is moved from github
> to launchpad:
>
> https://launchpad.net/burg
>
>   
Hello.Would you consider using bzr.sv.gnu.org rather than launchpad for
this? This would make collaboration easier. In fact I'm interested in
merging your changes that are usable into experimental

-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 



