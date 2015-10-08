Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk7GY-0006pP-CZ
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 05:13:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49767)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Zk4dK-0007zm-JO
	for grub-devel@gnu.org; Thu, 08 Oct 2015 02:24:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Zk4dH-0007fU-FM
	for grub-devel@gnu.org; Thu, 08 Oct 2015 02:24:54 -0400
Received: from mail-ig0-f177.google.com ([209.85.213.177]:36585)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Zk4dH-0007fQ-Bm
	for grub-devel@gnu.org; Thu, 08 Oct 2015 02:24:51 -0400
Received: by igcrk20 with SMTP id rk20so6048167igc.1
	for <grub-devel@gnu.org>; Wed, 07 Oct 2015 23:24:50 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=x1tTtoXdh2Uz7JaTqB8RgGAzJFm1+jXu1KhV9+koKr0=;
	b=mQpRTBaUeJZywbxQpJlxt7FoTjXT0bb/p+fPPLDojArEHImbmZT6c27367v0Kf6+vO
	VnJC3umClObmXOqBPXJFj7l+WGAbQ85JoaugKby4Hu7r5fd0pXB4L+1N/Jd/Wp5pyFDM
	+vwOsJtDfHUEqRcEo/p7QEzCKzNof0kchN5O/cO2Eqk20byKPhWp7vbCxl/SqPA2Z26Z
	RSaBN3AJ1VafHH1iqBl8/4f6G7z9bPgWylkLOu0mmfhwWg4hU8rLepgbIXcgwt7m7i6h
	yYkNdpLmKBVxi2hJcJ432NhoiNDWk2XJjWJhIZkvlgBIKVMHQ5WG8/vAZ73bKA/+S9ix
	vhBA==
X-Gm-Message-State: ALoCoQkenTgp91nZuvPE3zjbJCFdhIGqSXoEn5D7qro0/Yi3L/oM8dffJaMQrf6VfcsH/exzIlUG
MIME-Version: 1.0
X-Received: by 10.50.50.9 with SMTP id y9mr1850797ign.14.1444285490716; Wed,
	07 Oct 2015 23:24:50 -0700 (PDT)
Received: by 10.36.37.67 with HTTP; Wed, 7 Oct 2015 23:24:50 -0700 (PDT)
In-Reply-To: <5615A494.1050901@gmail.com>
References: <56158B2B.6040205@gmail.com>
	<CAKCeAn99_1P6=PX_MjUGmfJmDgk_2_RB4BELeFDMsc75aNZH6Q@mail.gmail.com>
	<5615A494.1050901@gmail.com>
Date: Thu, 8 Oct 2015 13:24:50 +0700
Message-ID: <CAG1y0scFse4kRbmiWLRQN3hzphe04GK4ukD_dL30c1z==kzs=Q@mail.gmail.com>
Subject: Re: GNU GRUB maintenance
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.177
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
X-List-Received-Date: Thu, 08 Oct 2015 06:24:56 -0000

On Thu, Oct 8, 2015 at 6:02 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 07.10.2015 23:36, SevenBits wrote:

>>     What other systems would be ok? It
>>     obviously has to be a free software and hosted on free software-frie=
ndly
>>     hosting. It also has to have an efficient 1-click merge (so that som=
eone
>>     with privileges can get any patch submitted to the system merged in
>>     couple of clicks).
>>
>>
>>
>> I know that git is pretty popular...
>>
> Git integration is a plus. Like gerrit: git based with a review system
> on top of it.

Is "has to be a free software" an absolute requirement?

Github, the web, is not open source. However it uses git, adds
features (like the "1-click merge" and organization), and free (to
use) for open source projects.

Some open source projects hosted on github (and use the organization featur=
e):
https://github.com/zfsonlinux
https://github.com/freeradius

Some open source projects using github as mirror:
https://help.github.com/articles/about-github-mirrors/

Github help on web-based pull request:
https://help.github.com/articles/using-pull-requests/
https://help.github.com/articles/merging-a-pull-request/

The downside with github that I can think of, is that for efficient
use of the "1-click merge" web interface, the pull request must be
created from the github interface (and the discussion will happen
there as well), as opposed to in the mailing list like what currently
happen. Then again, if the intention is simply to provide
"notification to the mailing list" (and no need to allow discussion
participation FROM the mailing list on the pull requests), you could
probably work around that by having a normal git account with
mailing-list address "watching" your repository.

--=20
Fajar

