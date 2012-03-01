Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S343A-0001MN-5C
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2012 06:19:56 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41129)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S3432-0001L1-Le
	for grub-devel@gnu.org; Thu, 01 Mar 2012 06:19:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S3430-0005Ci-Nl
	for grub-devel@gnu.org; Thu, 01 Mar 2012 06:19:48 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:51018)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S3430-0005C9-Er
	for grub-devel@gnu.org; Thu, 01 Mar 2012 06:19:46 -0500
Received: by eaal1 with SMTP id l1so153443eaa.0
	for <grub-devel@gnu.org>; Thu, 01 Mar 2012 03:19:44 -0800 (PST)
Received-SPF: pass (google.com: domain of phcoder@gmail.com designates
	10.14.94.200 as permitted sender) client-ip=10.14.94.200; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of phcoder@gmail.com
	designates 10.14.94.200 as permitted sender)
	smtp.mail=phcoder@gmail.com;
	dkim=pass header.i=phcoder@gmail.com
Received: from mr.google.com ([10.14.94.200])
	by 10.14.94.200 with SMTP id n48mr2823110eef.48.1330600784612 (num_hops
	= 1); Thu, 01 Mar 2012 03:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=8zBOwERXBXtnuyQ4bPgMUd8ak9w/yD2JZTCptKVaNq4=;
	b=CywbyUrpn4JLG3ncYpQAL64+ZKNve7lQABcpoQeLmim5DHwwKYyOElSARlCS0ub71b
	k5xY0GAJ+c7Su8XUv3YN03iTkVxHaQVA0FjwHxABNV6f8FpTzZSXsjUednFfpamULKMr
	uKBAidrV7rPVWHUlqwChgfa+1p+htsbRTjxZg=
Received: by 10.14.94.200 with SMTP id n48mr2172115eef.48.1330600784495;
	Thu, 01 Mar 2012 03:19:44 -0800 (PST)
Received: from debian.x201.phnet (15-234.197-178.cust.bluewin.ch.
	[178.197.234.15])
	by mx.google.com with ESMTPS id i10sm6167120eea.8.2012.03.01.03.19.42
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 01 Mar 2012 03:19:43 -0800 (PST)
Message-ID: <4F4F5B4C.1000204@gmail.com>
Date: Thu, 01 Mar 2012 12:19:40 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: hello
References: <20120301073738.1261aa19@f1r31c3r.f1r3b0x.f1r3w0rk>
In-Reply-To: <20120301073738.1261aa19@f1r31c3r.f1r3b0x.f1r3w0rk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
Cc: Chris C <chriscooper@coopertronix.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Mar 2012 11:19:54 -0000

On 01.03.2012 08:37, Chris C wrote:
> Hi
>
> I am sending a mail to access to the list.
Subscription is here: lists.gnu.org/mailman/listinfo/grub-devel
>
> I cant make head of tails to the new V2.0 beta0 code. Its very broken,
Just "very broken" is utterly unconstructive. You need to be more 
specific so we can discuss
> compiles and runs well. Cant see why it mkconfig makes a grub.cfg.new
> and no grub.cfg
Becyause grub.cfg.new is checked for syntax errors before being copied 
to grub.cfg
>
> Want to get involved in the code and thought rather than we going
> through file after file i would read up more on how you organise it
> before all that.
There is a developper manual.
> Thanks
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


