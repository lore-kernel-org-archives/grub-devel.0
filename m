Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7YS4-00074Z-Qk
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 12:18:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7YS2-00073g-HE
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:18:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7YS1-00073B-DL
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:18:02 -0400
Received: from [199.232.76.173] (port=52091 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7YS1-00072x-57
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:18:01 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:22015)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7YRz-0003A5-Vh
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:18:00 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1399093tia.10
	for <grub-devel@gnu.org>; Sat, 14 Jun 2008 09:17:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ZyJl+VITsFlouZG9QwEovaCD//aiCYJMZFAlexuTE3M=;
	b=J9TJpFcLqU9NSCro+6LvLfTV5/8sVv/WNXeVGx5N6E+HfOtxZCbwpnISWZGIExsUtG
	Xbt8Mv0dYW6b4NsLUdIeOCohhyDtatQAACOggq/S1ywdSFctmx9uHIa0QA8oNyWSm5ri
	DPnlmwDLdp+kkJnrqje5BQhBA6CsekJXauqPc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ccWy1Y6szphKMTRjd56nkEcLcLvks/YR39TpXb+Ce4sJwgAylvIdAqR2v5yKKx3U4y
	pdxksly6UPpNVSorA3RRHZEdNSofXF2EAeUblFHMY+8lpD1LFWDrRapBvVnXNe48gP+J
	YgFtPEgD6oKi6QUEqKF2PoXrL2ylJAEqhyJ2g=
Received: by 10.110.28.15 with SMTP id b15mr2787982tib.26.1213460277600;
	Sat, 14 Jun 2008 09:17:57 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 14 Jun 2008 09:17:57 -0700 (PDT)
Message-ID: <ca0f59980806140917k53181c54ld00df1847015098d@mail.gmail.com>
Date: Sun, 15 Jun 2008 00:17:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080614114344.GB5636@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
	<1213388057.21899.20.camel@dv> <20080614114344.GB5636@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Sat, 14 Jun 2008 16:18:02 -0000

On Sat, Jun 14, 2008 at 7:43 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, Jun 13, 2008 at 04:14:17PM -0400, Pavel Roskin wrote:
>>
>> Your patch should fix the issue with hardcoding block locations, if I
>> understand correctly.
>
> Notice that hardcoding block locations only happens when core.img doesn't
> fit in the post-mbr area.
>
> Which is a situation we should try to avoid by making core.img small, which
> means a smaller ext2.mod also helps ;-)
>
>> I was asking where journal support would be beneficial in userspace at
>> all.  And it has to be asked if journal support is useful at the boot
>> time.
>>
>> We have some code that is hard to get right and hard to test.  Yet it
>> will be run every time an unclean ext3 filesystem is found at the boot
>> time.  What are we gaining?  What is the situation where using the
>> journal is beneficial?  How likely is it to happen?  Is it possible that
>> we may be better off not using the journal?  How likely is that?
>>
>> The standard use of the journal is to make the filesystem consistent
>> after an unclean shutdown without having to run a time-consuming fsck.
>> Since grub is not writing anything to the disk, consistency is not
>> really important.  What's important got grub is reliability and ability
>> to access all files on the filesystem.
>>
>> > btw, the reiserfs driver is a little strange, it don't follow the
>> > normal path of grub_fshelp_read_file, perhaps we just disable the
>> > journal at the moment.
>>
>> My impression is that we need to make journal support experimental and
>> disabled by default for both ext3 and reiserfs.  It should only be
>> enabled by default if there are a good arguments why it's useful and a
>> testsuite to prove that it's reliable.
>
> How about a separate module?

Hi,

It's a good idea, perhaps I can add a journal layer on top of disk to
do the mapping transparently.

-- 
Bean


