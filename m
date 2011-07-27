Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QlzDA-0000U9-VQ
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2011 04:11:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56659)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QlzD6-0000SU-G1
	for grub-devel@gnu.org; Wed, 27 Jul 2011 04:11:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QlzD3-0001Pj-NZ
	for grub-devel@gnu.org; Wed, 27 Jul 2011 04:11:20 -0400
Received: from exchtp08.via.com.tw ([61.66.243.7]:37576)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QlzD2-0001PZ-Tk
	for grub-devel@gnu.org; Wed, 27 Jul 2011 04:11:17 -0400
Received: from mailtp.via.com.tw ([10.5.254.18]) by exchtp08.via.com.tw with
	Microsoft SMTPSVC(6.0.3790.4675); Wed, 27 Jul 2011 16:10:51 +0800
Received: from mailbj.viatech.com.cn ([10.2.254.21]) by mailtp.via.com.tw with
	Microsoft SMTPSVC(6.0.3790.4675); Wed, 27 Jul 2011 16:10:49 +0800
Received: from exchbj02.viatech.com.bj ([10.2.254.12]) by
	mailbj.viatech.com.cn with Microsoft SMTPSVC(6.0.3790.4675); 
	Wed, 27 Jul 2011 16:10:50 +0800
Received: from [10.2.8.35] ([10.2.8.35]) by exchbj02.viatech.com.bj with
	Microsoft SMTPSVC(6.0.3790.4675); Wed, 27 Jul 2011 16:10:49 +0800
Message-ID: <4E2FC81C.5060504@viatech.com.cn>
Date: Wed, 27 Jul 2011 16:11:08 +0800
From: Rock Cui <rockcui@viatech.com.cn>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:5.0) Gecko/20110627 Thunderbird/5.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub2 can not detect usb disk
References: <4E12B0B0.3020907@163.com>
	<4E030EF9.4060907@163.com>	<4E034071.9040205@gmail.com>
	<4E03FD0C.2060400@163.com>	<4E084A56.1030908@163.com>
	<4E084D04.4040001@gmail.com>	<4E0855C6.8060704@viatech.com.cn>
	<4E085945.3010408@gmail.com>	<4E092C1B.70906@viatech.com.cn>
	<4E095F02.9050504@gmail.com>	<4E0994B7.4080408@viatech.com.cn>
	<4E099895.4060808@gmail.com>	<4E09A6C7.5090205@163.com>
	<4E09B613.1020904@gmail.com>	<4E0BE1A5.6060009@163.com>
	<4E0C7D35.8070208@gmail.com>	<4E0D3864.4030408@viatech.com.cn>	<4E0D6FE3.3070601@viatech.com.cn>
	<4E0F88B7.70405@gmail.com>	<4E12B03E.3070007@163.com>	<168b6705.14fc1.130ffc306f7.Coremail.neverforget_2002@163.com>
	<4E1C2BFA.7080300@163.com> <4E28094E.90608@gmail.com>
In-Reply-To: <4E28094E.90608@gmail.com>
Content-Type: multipart/alternative;
	boundary="------------090908020408000409060206"
X-OriginalArrivalTime: 27 Jul 2011 08:10:49.0824 (UTC)
	FILETIME=[B22D8600:01CC4C34]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
X-Received-From: 61.66.243.7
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
X-List-Received-Date: Wed, 27 Jul 2011 08:11:23 -0000

This is a multi-part message in MIME format.
--------------090908020408000409060206
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

The usb keyboard can not work. I have added the usb_keyboard.mod into 
the image.
I think if no ehci support, the usb device will run with full-speed or 
low-speed, because of uhci/ohci support.

> On 12.07.2011 13:11, Cui Lei wrote:
>> Hi Vladimir, I have not received you reply for some days. I think you must be very busy, so I did some works on my own way.
>> I tested dozens of versions between r2249 and r3229. I found that most of them can boot my machine with "--with-platform=multiboot" option rather than "--with-platform=coreboot" option. The latest one I used is r3200, I think it should
>> support usb device nicely. I added usb.mod uhci.mod usbms.mod usbtest.mod into the image(payload.elf), but it can not detect
>> my usb disk stilly. But if I plug a usb stick into my board after booting into the grub shell( grub>  ), I get these message:
>>
>> /*********************************************************************************/
>> 	grub>  bus/usb/usbhub.c:208: total=250
>>
>> 	bus/usb/usbtrans.c:93: control: reqtype=0x80 req=0x06 val=0x100 idx=0x00
>>
>> 	size=8
>>
>> 	bus/usb/usbtrans.c:120: control: transfer = 0x7fe4cec0, dev = 0x7fe36ea0
>>
>> 	bus/usb/usbtrans.c:187: control: err=7
> It looks like GRUB has seen the device but no real data was transfered.
> Could you try with low-speed device? E.g. keyboard. I think you may need
> ehci driver (Ales( recently coded one)
>> /*******************************************************************************************************/
>>
>> I looked at the source code and found err7 is time out error, I don't
>> know how to fix it.
>> I need your help and anyone's advices. It is long time I have spended
>> on this project. So look forward to your replay.
>> Thank you in advance.
>>
>> BRs,
>>
>> Rock.
>>
>>
>>
>>> I have read the source code about the mmap of grub and of corebootV4,
>>> I found that the size of their table header struct are not same, and
>>> I think ,in the file "mmap.c" of grub2,on the 53rd line, the offset
>>> of the first table item may be error.
>>>
>>> BRs,
>>> Rock.
>>>
>>> At 2011-07-05 14:35:28,"Cui Lei"<neverforget_2002@163.com>  wrote:
>>>
>>>      I think the "skip=2146422784" is too big.
>>>>        I received you reply this monday, then my office PC had a
>>>>      problem ,can not power on, so I write you late.
>>>>      I have tried to run "dd", but got "Reading a error address".
>>>>>      On 01.07.2011 08:57, Rock Cui wrote:
>>>>>>      Sorry,I am careless, my log file is not empty, please refer to the
>>>>>>      attachment.
>>>>>>
>>>>>      I would also need another memory location for full diagnostics:
>>>>>      sudo dd if=/dev/mem of=tables bs=1 count=65536 skip=2146422784
>>>>>      Looking at the code, the only way it can hang AFAICT should be fixed by
>>>>>      attached patch (mostly guessing)
>>>>>>>      1. I have tried the "--with-platform=multiboot" option, but when
>>>>>>>      booting it show me:
>>>>>>>      /*********************/
>>>>>>>      Welcome to GRUB!
>>>>>>>      out of memory
>>>>>>>      Aborted.
>>>>>>>      /*********************/
>>>>>>>      2. The /dev/mem you need , how can I get it? I want it should be from
>>>>>>>      the "/" , then I must enter the ubuntu.
>>>>>>>      So I use the grub1.98 as coreboot payload and boot my ubuntu11.04.
>>>>>>>      But when I copy the /dev/mem to a log file with "sudo",
>>>>>>>      I was told "You can not do it!" : (
>>>>>>>
>>>>>>>
>>>>>>>>      On 30.06.2011 04:38, Cui Lei wrote:
>>>>>>>>>      I have found the the last version which can boot my machine, it is
>>>>>>>>>      the r2348. The r2349 can not boot it.
>>>>>>>>>      So I checked out the changelog from 2348 to 2349 :
>>>>>>>>>
>>>>>>>>      Ironically I did it because i386-coreboot didn't work in my tests.
>>>>>>>>      Could
>>>>>>>>      you send me the first 128K of /dev/mem ? Meanwhile you can try
>>>>>>>>      i386-multiboot port.
>>>>>>>>
>>>>>>>>      _______________________________________________
>>>>>>>>      Grub-devel mailing list
>>>>>>>>      Grub-devel@gnu.org
>>>>>>>>      https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>>      _______________________________________________
>>>>>>>      Grub-devel mailing list
>>>>>>>      Grub-devel@gnu.org
>>>>>>>      https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>>
>>>>>>      _______________________________________________
>>>>>>      Grub-devel mailing list
>>>>>>      Grub-devel@gnu.org
>>>>>>      https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>>      _______________________________________________
>>>>>      Grub-devel mailing list
>>>>>      Grub-devel@gnu.org
>>>>>      https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--------------090908020408000409060206
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta content="text/html; charset=ISO-8859-1"
      http-equiv="Content-Type">
  </head>
  <body bgcolor="#FFFFFF" text="#000000">
    The usb keyboard can not work. I have added the usb_keyboard.mod
    into the image. <br>
    I think if no ehci support, the usb device will run with full-speed
    or low-speed, because of uhci/ohci support.<br>
    <br>
    <blockquote cite="mid:4E28094E.90608@gmail.com" type="cite">
      <pre wrap="">On 12.07.2011 13:11, Cui Lei wrote:
</pre>
      <blockquote type="cite">
        <pre wrap="">Hi Vladimir, I have not received you reply for some days. I think you must be very busy, so I did some works on my own way.
I tested dozens of versions between r2249 and r3229. I found that most of them can boot my machine with "--with-platform=multiboot" option rather than "--with-platform=coreboot" option. The latest one I used is r3200, I think it should 
support usb device nicely. I added usb.mod uhci.mod usbms.mod usbtest.mod into the image(payload.elf), but it can not detect
my usb disk stilly. But if I plug a usb stick into my board after booting into the grub shell( grub&gt; ), I get these message:

/*********************************************************************************/
	grub&gt; bus/usb/usbhub.c:208: total=250

	bus/usb/usbtrans.c:93: control: reqtype=0x80 req=0x06 val=0x100 idx=0x00

	size=8

	bus/usb/usbtrans.c:120: control: transfer = 0x7fe4cec0, dev = 0x7fe36ea0

	bus/usb/usbtrans.c:187: control: err=7
</pre>
      </blockquote>
      <pre wrap="">It looks like GRUB has seen the device but no real data was transfered.
Could you try with low-speed device? E.g. keyboard. I think you may need
ehci driver (Ale&#353; recently coded one)
</pre>
      <blockquote type="cite">
        <pre wrap="">/*******************************************************************************************************/

I looked at the source code and found err7 is time out error, I don't
know how to fix it.
I need your help and anyone's advices. It is long time I have spended
on this project. So look forward to your replay.
Thank you in advance.

BRs,

Rock.



</pre>
        <blockquote type="cite">
          <pre wrap="">I have read the source code about the mmap of grub and of corebootV4,
I found that the size of their table header struct are not same, and
I think ,in the file "mmap.c" of grub2,on the 53rd line, the offset
of the first table item may be error.

BRs,
Rock.

At 2011-07-05 14:35:28&#65292;"Cui Lei" <a class="moz-txt-link-rfc2396E" href="mailto:neverforget_2002@163.com">&lt;neverforget_2002@163.com&gt;</a> wrote:

    I think the "skip=2146422784" is too big.
</pre>
          <blockquote type="cite">
            <pre wrap="">      I received you reply this monday, then my office PC had a
    problem ,can not power on, so I write you late.
    I have tried to run "dd", but got "Reading a error address".
</pre>
            <blockquote type="cite">
              <pre wrap="">    On 01.07.2011 08:57, Rock Cui wrote:
</pre>
              <blockquote type="cite">
                <pre wrap="">    Sorry&#65292;I am careless, my log file is not empty, please refer to the
    attachment.

</pre>
              </blockquote>
              <pre wrap="">    I would also need another memory location for full diagnostics:
    sudo dd if=/dev/mem of=tables bs=1 count=65536 skip=2146422784
    Looking at the code, the only way it can hang AFAICT should be fixed by
    attached patch (mostly guessing)
</pre>
              <blockquote type="cite">
                <blockquote type="cite">
                  <pre wrap="">    1. I have tried the "--with-platform=multiboot" option, but when
    booting it show me:
    /*********************/
    Welcome to GRUB!
    out of memory
    Aborted.
    /*********************/
    2. The /dev/mem you need , how can I get it? I want it should be from
    the "/" , then I must enter the ubuntu.
    So I use the grub1.98 as coreboot payload and boot my ubuntu11.04.
    But when I copy the /dev/mem to a log file with "sudo",
    I was told &#8220;You can not do it!&#8221; : (


</pre>
                  <blockquote type="cite">
                    <pre wrap="">    On 30.06.2011 04:38, Cui Lei wrote:
</pre>
                    <blockquote type="cite">
                      <pre wrap="">    I have found the the last version which can boot my machine, it is
    the r2348. The r2349 can not boot it.
    So I checked out the changelog from 2348 to 2349 :

</pre>
                    </blockquote>
                    <pre wrap="">    Ironically I did it because i386-coreboot didn't work in my tests.
    Could
    you send me the first 128K of /dev/mem ? Meanwhile you can try
    i386-multiboot port.

    _______________________________________________
    Grub-devel mailing list
    <a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
    <a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
                  </blockquote>
                  <pre wrap="">    _______________________________________________
    Grub-devel mailing list
    <a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
    <a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>

</pre>
                </blockquote>
                <pre wrap="">    _______________________________________________
    Grub-devel mailing list
    <a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
    <a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
              </blockquote>
              <pre wrap="">

    _______________________________________________
    Grub-devel mailing list
    <a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
    <a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
            </blockquote>
            <pre wrap="">
</pre>
          </blockquote>
          <pre wrap="">


</pre>
        </blockquote>
        <pre wrap="">

_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
      </blockquote>
      <pre wrap="">

</pre>
      <br>
      <fieldset class="mimeAttachmentHeader"></fieldset>
      <br>
      <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------090908020408000409060206--

