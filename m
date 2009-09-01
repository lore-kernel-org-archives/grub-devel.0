Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiUDJ-0007pC-Gk
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 10:20:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiUDH-0007lS-8R
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:19:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiUDC-0007i3-Hl
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:19:58 -0400
Received: from [199.232.76.173] (port=34319 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiUDC-0007hy-El
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:19:54 -0400
Received: from mail-pz0-f193.google.com ([209.85.222.193]:57786)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MiUDB-0005Aw-QU
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:19:54 -0400
Received: by mail-pz0-f193.google.com with SMTP id 31so22876pzk.6
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 07:19:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=HW7L7jKW3bFDcGPBnWVPwUW3ONOtHfxeL1cII5aNCdU=;
	b=iXH/e1FfYgGvoKhyKOpGVG6QqqopreANwuS1ECYEUNs0h8AMkArW/1tSv9qCSiqS91
	EpyuHu0wWT8sVkTLDScufhR3MBYrOCPzCftAdo6WQvUP9kSfpkljFBeIRZW+FCanUdhL
	FoqwkzgwXLc1azYXli+Gs0BRwfWzJLAi4VEkY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=oVNRK/dFcGaBnniCDtkn/GN+t8rgzaoYT/KFOqaE8SHnKUI/xivJ7zhSnlL5wlVXPd
	HbI6sze8GEac/3LDpP+PKU+g6kNqu5ukM1aFwH5NBnAZrqNQIr18/qjchd2oR1ywsv33
	df+KqMgenGokFWBfVOka3dZkVgMFuVOiFR0Ls=
MIME-Version: 1.0
Received: by 10.140.174.14 with SMTP id w14mr1594750rve.285.1251814793511; 
	Tue, 01 Sep 2009 07:19:53 -0700 (PDT)
In-Reply-To: <d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
	<ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
	<d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
Date: Tue, 1 Sep 2009 22:19:53 +0800
Message-ID: <ca0f59980909010719w1996577fj455563f98a6a8e4b@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Tue, 01 Sep 2009 14:19:59 -0000

On Tue, Sep 1, 2009 at 10:12 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Tue, Sep 1, 2009 at 4:04 PM, Bean<bean123ch@gmail.com> wrote:
>> On Tue, Sep 1, 2009 at 9:44 PM, Vladimir 'phcoder'
>> Serbinenko<phcoder@gmail.com> wrote:
>>> It looks like grub2's codebase triggers bugs in old compiler. I don't
>>> feel like we should support these compilers at all. Hence this patch.
>>> If someone wants to use older compiler he's free to patch this check
>>> out but this way he's aware that we don't support gcc prior to 4.2
>>
>> Hi,
>>
>> I don't think it's gcc's version that's causing the problem, it's the
>> bug of some local port like apple's gcc. In fact, I've been using
>> mingw gcc 3.4.5 for a long time and doesn't seem to have issue. It'd
>> be nice to locate the specific bug and write a small test problem to
>> check for it (something like NESTED_FUNC_ATTR), instead of reply
>> blindly on gcc version. (what if apple's gcc-4.2 also contain some bug
>> ?)
> There was a test to check for it but it was removed because there is
> no way to do such check in cross-compiler environment.
> Even if gcc<4.2 seem to work ok I think we shouldn't waste resources
> on it and officially declare a minimal requirement ("you're free to go
> under requirement but don't post bugreports if you do")

Hi,

Could you post a small test problem that illustrate the bug ?

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


