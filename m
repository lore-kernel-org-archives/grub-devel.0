Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Isiwf-0001xW-1V
	for mharc-grub-devel@gnu.org; Thu, 15 Nov 2007 12:56:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Isiwd-0001x8-9v
	for grub-devel@gnu.org; Thu, 15 Nov 2007 12:56:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IsiwY-0001wC-Qc
	for grub-devel@gnu.org; Thu, 15 Nov 2007 12:56:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IsiwY-0001w4-Mf
	for grub-devel@gnu.org; Thu, 15 Nov 2007 12:55:58 -0500
Received: from nz-out-0506.google.com ([64.233.162.228])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1IsiwY-0000zJ-7z
	for grub-devel@gnu.org; Thu, 15 Nov 2007 12:55:58 -0500
Received: by nz-out-0506.google.com with SMTP id f1so577993nzc
	for <grub-devel@gnu.org>; Thu, 15 Nov 2007 09:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=/VLie/k9dGwnA/vGd5nRo6VWp931UFcJ7hqNW8o0fps=;
	b=gLT01l0tX5/BF/K02sQIb4HHs2dnAZkxTeh0jXbCT6YJCh4xDhGd37aDdKdWzHT/+Xi1hUy6/Odajm6BsuXMsz7ZvRbbSXzP5gt/dPuL3/vfIOzphs9MJYDi/ghJ2IAOjhFui9hebJ9fR0Qw/+BhmafZN0gS+cBFJwnQzeGvLPY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=Zc3rlkoKKnyTzC2xQgYAJnU5yj/GGqf55vsx2sjPwueLs0KZdPiCsP7l4YeUVe66bKrO2Ll4sS3e32LKWt5Zrz7pau5Q32BQI1BGod+WvKYRHIXysRS5Wd8XgD4cJeS6mlf3ts1ckyNqFzI92iDBRPwpIt01N9fp00thtxVIxEo=
Received: by 10.142.226.2 with SMTP id y2mr239846wfg.1195149354349;
	Thu, 15 Nov 2007 09:55:54 -0800 (PST)
Received: by 10.140.191.10 with HTTP; Thu, 15 Nov 2007 09:55:54 -0800 (PST)
Message-ID: <94a0ccbc0711150955r1a38cfe8jd1f26ad904da729c@mail.gmail.com>
Date: Thu, 15 Nov 2007 20:55:54 +0300
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <473b2b28.1219360a.64b9.ffffcf33SMTPIN_ADDED@mx.google.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_5237_5857783.1195149354293"
References: <473b2b28.1219360a.64b9.ffffcf33SMTPIN_ADDED@mx.google.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 45, Issue 30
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
X-List-Received-Date: Thu, 15 Nov 2007 17:56:03 -0000

------=_Part_5237_5857783.1195149354293
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

>Hi,

>On Nov 14, 2007 4:48 PM, Oleg Strikov <oleg.strikov@gmail.com> wrote:
>> Good day!
>> Ive created my own grub file validation module, but I can only make it by
>> renaming to standart "hello module" :(
>>
>> What ive done:
>> 1) add my module source into ./commands folder
>> 2) add validate.mod to pkgdata_MODULES (common.rmk)
>> 3) add some template data
>>     # For validate.mod.
>>     validate_mod_SOURCES = commands/validate.c
>>     validate_mod_CFLAGS = $(COMMON_CFLAGS)
>>     validate_mod_LDFLAGS = $(COMMON_LDFLAGS)
>> to the same file
>>
>> What point ive forgotten?

>make sure you install "ruby".

>--
>Bean

Thank you for your attention, but ive got ruby already :(
ruby --version
ruby 1.8.6 (2007-03-13 patchlevel 0) [i486-linux]

------=_Part_5237_5857783.1195149354293
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,<br><br>&gt;Hi,<br><br>&gt;On Nov 14, 2007 4:48 PM, Oleg Strikov &lt;<a href="mailto:oleg.strikov@gmail.com">oleg.strikov@gmail.com</a>&gt; wrote:<br>&gt;&gt; Good day!<br>&gt;&gt; Ive created my own grub file validation module, but I can only make it by
<br>&gt;&gt; renaming to standart &quot;hello module&quot; :(<br>&gt;&gt;<br>&gt;&gt; What ive done:<br>&gt;&gt; 1) add my module source into ./commands folder<br>&gt;&gt; 2) add validate.mod to pkgdata_MODULES (common.rmk
)<br>&gt;&gt; 3) add some template data<br>&gt;&gt; &nbsp; &nbsp; # For validate.mod.<br>&gt;&gt; &nbsp; &nbsp; validate_mod_SOURCES = commands/validate.c<br>&gt;&gt; &nbsp; &nbsp; validate_mod_CFLAGS = $(COMMON_CFLAGS)<br>&gt;&gt; &nbsp; &nbsp; validate_mod_LDFLAGS = $(COMMON_LDFLAGS)
<br>&gt;&gt; to the same file<br>&gt;&gt;<br>&gt;&gt; What point ive forgotten?<br><br>&gt;make sure you install &quot;ruby&quot;.<br><br>&gt;--<br>&gt;Bean<br><br>Thank you for your attention, but ive got ruby already :(
<br>ruby --version<br>ruby 1.8.6 (2007-03-13 patchlevel 0) [i486-linux]<br><br>

------=_Part_5237_5857783.1195149354293--


