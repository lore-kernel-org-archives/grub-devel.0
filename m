Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1abKdW-00089j-K3
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 23:13:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41546)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1abKdT-00088O-Lz
	for grub-devel@gnu.org; Wed, 02 Mar 2016 23:13:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1abKdS-0003S9-Vm
	for grub-devel@gnu.org; Wed, 02 Mar 2016 23:13:11 -0500
Received: from mail-vk0-x241.google.com ([2607:f8b0:400c:c05::241]:36185)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1abKdS-0003S1-P1
	for grub-devel@gnu.org; Wed, 02 Mar 2016 23:13:10 -0500
Received: by mail-vk0-x241.google.com with SMTP id k196so634943vka.3
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 20:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=YExKGabUJbndTAtcT8OIWHD7hEiZhxtOjskliO5e4s4=;
	b=FRPWkG3BEMMSKZzmtZC93uvk7zo3XktmpO+sSqgbrqGyFPImWFx32kIgZAXjF07NWn
	St9V3AYHi+vAJ6XQD0+jJSc0GcUu3m0FCfpNdxwI/TO6b6nYuomSdcpppmcXrNVWW+ye
	HD064XC0q1D8hghrc789X9OrDbNCv0By5QmvBZQMMrc4gBzBeWxQxmWO3MYksnBl2JE/
	HSIvSwSiryWqdcbyZ8VVLHK8fEn5DKUOiTdvaIqgWfLDfRdtY+0qG/Tm5qHB6gxqEAKS
	xlYFttUvefvsJ5Zv3N48nx4ek0jBYT1Db6ySRJb2ROQePtRzdl748ktJtPyV93aryz1P
	qwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=YExKGabUJbndTAtcT8OIWHD7hEiZhxtOjskliO5e4s4=;
	b=TKZvFJllf6olIvZhCfOo6t9nfV8Kt06uuCNJ8YDY0+3oR+P77MevZJHf2ZIPMVK7rD
	4qXPoIf3kmHf4ZjaIRBc/hV3a7Xm0qplKW2ozsPt2+BoOpQrCLPhjLw8kKYoRjsCl+D/
	czzMn7AbPhr1si2ftBvOl0QpAFRymHVqLAcLhXXGz03iQS1QX9iRXkhBXyOQbV5ohOji
	/rTRScvMssjkd4WhHl/s677KFbEc/blHS4OKSA8DVUxqRM4XYrpDZ8RaI1VL7vN4GqbJ
	sysgKfnwXtaet78S8VYIhKRUqbn218xs29AOS7i0yit0G5lf++4ZrU/Fs7/+QJv3hEI9
	H7Kw==
X-Gm-Message-State: AD7BkJLS3mGJSgA/pWG+qHwpzg5WNVW8fex7BQmrHGBZOCbUbfyAeFEDsjTMVikjcJb5I1AyxtvC8gX+3hGAlQ==
MIME-Version: 1.0
X-Received: by 10.31.173.18 with SMTP id w18mr281440vke.31.1456978389659; Wed,
	02 Mar 2016 20:13:09 -0800 (PST)
Received: by 10.176.2.183 with HTTP; Wed, 2 Mar 2016 20:13:09 -0800 (PST)
In-Reply-To: <56D73A44.6010602@gmail.com>
References: <87y4af9ox0.fsf@gmail.com>
	<56D73A44.6010602@gmail.com>
Date: Wed, 2 Mar 2016 23:13:09 -0500
Message-ID: <CAEvUa7k1qmV9JvrhzQsDb3O6fKbKxq-z=r0q3YCKyAWup+YZzw@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] Add a module for retrieving SMBIOS information
From: David Michael <fedora.dm0@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::241
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 03 Mar 2016 04:13:12 -0000

On Wed, Mar 2, 2016 at 2:08 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> Two nitpicks otherwise looks good. Thanks!

Thanks for reviewing these again.  I agree with your suggestions, but
do they warrant another updated patch, or can those changes just be
squashed onto this commit?

Also, since sending this, Leif Lindholm has proposed a patch for
sharing the EFI table lookup code, which is functionality used by this
module.  Is that something that would be included in 2.02?  Should I
make a quick update to this to use the new function?

Thanks.

David

