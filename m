Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGM9i-0000it-N6
	for mharc-grub-devel@gnu.org; Mon, 24 Sep 2012 23:49:54 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33515)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGM9g-0000iP-Ba
	for grub-devel@gnu.org; Mon, 24 Sep 2012 23:49:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGM9e-0000SL-W7
	for grub-devel@gnu.org; Mon, 24 Sep 2012 23:49:52 -0400
Received: from mail-gg0-f169.google.com ([209.85.161.169]:47014)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGM9e-0000SG-Qz
	for grub-devel@gnu.org; Mon, 24 Sep 2012 23:49:50 -0400
Received: by ggnf4 with SMTP id f4so1918059ggn.0
	for <grub-devel@gnu.org>; Mon, 24 Sep 2012 20:49:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=J5Bq9CU65Dw2bvidVEZ+qsLjhsRcebYCDoOflGhg5OQ=;
	b=ak0GKjTUoK+t7C2AdIhBDvRDOOzFDJwMB0MpmOiSDY9YQDUoFNzsS16hlyxSDidMWC
	kGG2PMSdhzEmF9OMf+T86jMe00556jn/U+VfTCUUS1kWlY7VCiTDgHWbu7J7GAJz7u4t
	uldGFIMSI8gHO5CufFv0fxyZovl7HZjZhkt/T5P+uuMkPJlz70Jr3CQ82hl+xV1obHFW
	inCogxIMJjar9+HxPYl+DMf/FWf2gkLr1vAiSHFfZSgFkGSjUcl60/LIWAFgsdY8EHJQ
	bqN9hGwbDJ9VgTKM+WJSFn9bR8+pzMIbA6dShmv/CNiLxGVUQGTMqdEg+I8szx8yg4YW
	wi1Q==
MIME-Version: 1.0
Received: by 10.236.85.196 with SMTP id u44mr7039139yhe.49.1348544990183; Mon,
	24 Sep 2012 20:49:50 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.100.206.9 with HTTP; Mon, 24 Sep 2012 20:49:50 -0700 (PDT)
In-Reply-To: <506029C8.8000804@kiilerich.com>
References: <1348469509-21079-1-git-send-email-mchang@suse.com>
	<506029C8.8000804@kiilerich.com>
Date: Tue, 25 Sep 2012 11:49:50 +0800
X-Google-Sender-Auth: _6NPvVcsq6omZ-R9eFni-jvtOOA
Message-ID: <CAOx4COX7G=UYCOPCjUciff5WCLYCJofQ2p7ETDJrxTDQfgx5XQ@mail.gmail.com>
Subject: Re: [PATCH] suppress error message "/grub2/locale/en.mo.gz not found"
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.161.169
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
X-List-Received-Date: Tue, 25 Sep 2012 03:49:53 -0000

2012/9/24 Mads Kiilerich <mads@kiilerich.com>:
> On 09/24/2012 08:51 AM, Michael Chang wrote:
>>
>> We don't insert gettext module if message catalog file missing to
>> prevent error message from being logged.
>>
>> Signed-off-by: Michael Chang <mchang@suse.com>
>> ---
>>   util/grub.d/00_header.in |   10 +++++++---
>>   1 files changed, 7 insertions(+), 3 deletions(-)
>>
>> diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
>> index bb34ef2..d438d52 100644
>> --- a/util/grub.d/00_header.in
>> +++ b/util/grub.d/00_header.in
>> @@ -182,10 +182,14 @@ EOF
>>     # Gettext variables and module
>>   if [ "x${LANG}" != "xC" ] ; then
>
>
> Couldn't / sholdn't this check be replaced by the new check you introduce?

Yes. It should be done in mkconfig, which is in general better than in
run-time. The problem is that I don't know how to get $prefix
environment grub2 set implicitly at runtime. (It seems to be retrieved
somewhere from grub module header but I can't tell in exact).

>
>
>> +# We don't insert gettext module if message catalog file missing
>> +# To prevent error message from being logged (bnc#771393)
>
>
> That seems like a reference to some (internal Suse?) bugtracker? To me it is
> https://bugzilla.redhat.com/show_bug.cgi?id=817187 , but I guess
> https://savannah.gnu.org/bugs/?35880 is the best reference.

The bug is public report against openSUSE 12.2 :
https://bugzilla.novell.com/show_bug.cgi?id=771393

>
>
>>     cat << EOF
>> -  set locale_dir=\$prefix/locale
>> -  set lang=${grub_lang}
>> -  insmod gettext
>> +  if [ -f "\$prefix/locale/${grub_lang}.mo" ] ; then
>> +    set locale_dir=\$prefix/locale
>> +    set lang=${grub_lang}
>> +    insmod gettext
>> +  fi
>>   EOF
>>   fi
>
>
> I'm +1 for the principle, but does it really work for real world locales
> like de_DE which will use de.mo on runtime?

No it doesn't. :(

>
> I would guess that it also should handle all the logic in gettext.c
> grub_gettext_init_ext() and grub_mofile_open_lang() and how these functions
> are invoked: .gz extension, _CC stripping and primary/secondary locale_dir.

You're right. All logics in gettext.c should be considered and
implemented in the patch, otherwise it would cause regressions.

>
> (I would prefer if all this processing could be done in mkconfig instead of
> on runtime, but I guess the desire for backward compatibility prevents
> that.)
>
> (It also seems to me like the current system lacks support for fallback from
> ll_CC@unknownvariant to ll_CC and ll. I don't know if that is a real
> problem.)

Thank you for your great review here, and please forgive my ignorant
not checking the gettext.c before working the patch. :)

Regards,
Michael

>
> /Mads
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

