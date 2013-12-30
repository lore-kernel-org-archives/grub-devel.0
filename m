Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxbOj-0007yU-Ou
	for mharc-grub-devel@gnu.org; Mon, 30 Dec 2013 06:52:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59503)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxbOh-0007xm-96
	for grub-devel@gnu.org; Mon, 30 Dec 2013 06:52:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxbOf-0000Oy-T5
	for grub-devel@gnu.org; Mon, 30 Dec 2013 06:52:39 -0500
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:46427)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxbOf-0000Os-MM
	for grub-devel@gnu.org; Mon, 30 Dec 2013 06:52:37 -0500
Received: by mail-wi0-f173.google.com with SMTP id hn9so11572613wib.6
	for <grub-devel@gnu.org>; Mon, 30 Dec 2013 03:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=L0N/aVxTD4ejWLkriGvXEb4XShbSckfWN77NPQpst6o=;
	b=Hw6PZrWBsPnwJk3U0gUyA9U+Yuj7TUndIagDU/oHKm4FTttGi9FWnqVEzEDif6p/kU
	q09kK57GglO7dBVl25vpSCQHSp4dYnJFtCA2zmY6ANPcJbgCu3d4tYs39Phvyltc8nVS
	QG/7m/qT7JCnUG+UFDV/BF0rNTVBcGBhGc9iQkssKdVJXX97omv3JiEu+Q0fd9kJyALX
	gWnmaomsQWuPlKuIRg2aZq29BW2oyJn5gUQLUC/KPvZLmZ4+9901TFykKAAHpjXuLZs8
	8Z3WweiF4+jpLrQaIaoyXv828zgRKqGlKBjQhIHNIypE/37cE308Ba4GXmc46fUQTvac
	XcUA==
MIME-Version: 1.0
X-Received: by 10.194.24.65 with SMTP id s1mr3542196wjf.38.1388404356345; Mon,
	30 Dec 2013 03:52:36 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 30 Dec 2013 03:52:36 -0800 (PST)
In-Reply-To: <52C158EC.1030508@gmail.com>
References: <CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<20131230101816.GA12355@linux-dsax.tai.apac.novell.com>
	<52C158EC.1030508@gmail.com>
Date: Mon, 30 Dec 2013 15:52:36 +0400
Message-ID: <CAA91j0VfXta+pQGDgOmBEBG=VO0qre--XnfsikY=gBO47eGSXw@mail.gmail.com>
Subject: Re: booting btrfs
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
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
X-List-Received-Date: Mon, 30 Dec 2013 11:52:40 -0000

On Mon, Dec 30, 2013 at 3:28 PM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 30.12.2013 11:18, Michael Chang wrote:
>> On Mon, Dec 23, 2013 at 08:43:34PM -0700, Chris Murphy wrote:
>>>
>>> On Dec 23, 2013, at 7:26 PM, Michael Chang <mchang@suse.com> wrote:
>>>
>>>> Now I tend to agree that supporting config for snapshot booting
>>>> shouldn't be upstream's consideration due to it's compliexity and
>>>> dependency to system, Despite on this, I still like to ask : Did
>>>> upstream think about any patch trying to provide relative path support
>>>> for btrfs subvolume name or id's a worthy work or not?
>>>
>>> My vague recollection is that it did used to work this way before 2.00,=
 but maybe was unintended?
>>
>> It used to follow relative path of set-default volume, but was reverted
>> to always use absolute path of real root. It's similar to my question
>> but mine is to have a path intepretation per any subvolume set via
>> environment variable or so.
>>
>> It will work like this way.
>>
>> set btrfs_subvol=3D.snapshot_1
>> <All path intepretation by the .snapshot_1 subvolume ..>
>>
>> set btrfs_subvol=3D.snapshot_2
>> <All path intepretation by the .snapshot_2 subvolume ..>
>>
>> But this would bring ambiguous path back that I'm not sure a good idea
>> or not to have such feature.
>>
> No. Just add $btrfs_subvol into paths that you want modified.

I do not think that even this is required. We already have
${config_directory} so configuraton simply can be done relative to it.

>>
>> Yes. I think this is suggested approch for modifying grub configs.
>> What bothers me in hooking into grub-mkconfig is it takes time to
>> finish the "entire" config and will slow down snapshot tools in
>> creating the snapshot if we hook grub-mkconfig into it's post
>> processing scripts.
>>
>> Does offer an option like `--run-script=3D90_btrfs_snapshot` to
>> grub-mkconfig feasible or not? My apologies if this is off topic
>> here.
>>
> Not necessarry.Read my e-mail for explanation on how to do sanely and
> raise any problems you see with it.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

