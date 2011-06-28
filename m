Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QbTvl-0008O5-C2
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2011 04:46:01 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QbTvg-0008Mr-O2
	for grub-devel@gnu.org; Tue, 28 Jun 2011 04:45:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QbTvc-0007gW-Pm
	for grub-devel@gnu.org; Tue, 28 Jun 2011 04:45:55 -0400
Received: from exchtp08.via.com.tw ([61.66.243.7]:59993)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QbTvZ-0007d9-Mi
	for grub-devel@gnu.org; Tue, 28 Jun 2011 04:45:50 -0400
Received: from mailtp.via.com.tw ([10.5.254.18]) by exchtp08.via.com.tw with
	Microsoft SMTPSVC(6.0.3790.4675); Tue, 28 Jun 2011 16:45:38 +0800
Received: from mailbj.viatech.com.cn ([10.2.254.21]) by mailtp.via.com.tw with
	Microsoft SMTPSVC(6.0.3790.4675); Tue, 28 Jun 2011 16:45:42 +0800
Received: from exchbj02.viatech.com.bj ([10.2.254.12]) by
	mailbj.viatech.com.cn with Microsoft SMTPSVC(6.0.3790.4675); 
	Tue, 28 Jun 2011 16:45:37 +0800
Received: from [10.2.8.35] ([10.2.8.35]) by exchbj02.viatech.com.bj with
	Microsoft SMTPSVC(6.0.3790.4675); Tue, 28 Jun 2011 16:45:37 +0800
Message-ID: <4E0994B7.4080408@viatech.com.cn>
Date: Tue, 28 Jun 2011 16:45:43 +0800
From: Rock Cui <rockcui@viatech.com.cn>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.17) Gecko/20110516 Thunderbird/3.1.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub2 can not detect usb disk
References: <4E030EF9.4060907@163.com>	<4E034071.9040205@gmail.com>	<4E03FD0C.2060400@163.com>	<4E084A56.1030908@163.com>	<4E084D04.4040001@gmail.com>	<4E0855C6.8060704@viatech.com.cn>	<4E085945.3010408@gmail.com>	<4E092C1B.70906@viatech.com.cn>
	<4E095F02.9050504@gmail.com>
In-Reply-To: <4E095F02.9050504@gmail.com>
Content-Type: multipart/alternative;
	boundary="------------060101030707000302050300"
X-OriginalArrivalTime: 28 Jun 2011 08:45:37.0246 (UTC)
	FILETIME=[C06617E0:01CC356F]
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
X-List-Received-Date: Tue, 28 Jun 2011 08:45:59 -0000

This is a multi-part message in MIME format.
--------------060101030707000302050300
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I had tried to use the grub1.99rc2 as a payload of coreboot at the 
beginning, but it can not boot my machine,  so I changed to 1.98, then 
booting succeed. I want to insmod the uhci.mod and usbms.mod to support 
USB,
but they are not exit in my build folder. If I run "configure" with 
"--with-platform=pc", they will be there, but
with "--with-platform=coreboot", I can not found them. I don't know what 
should I do to get them for i386-coreboot, so I use the two modules 
which were built with "--with-platform=pc" in my payload.elf.
Surprising, they can be insmoded and run in the grub-shell , but 
unfortunately, I got those logs, they can not
work.


> On 28.06.2011 03:19, Rock Cui wrote:
>> COREBOOTV4   GRUB1.98
>>
> USB in 1.98 has a lot of problems. Please use something more recent.
> Ideally HEAD
>>> Which GRUB version is it?
>>>>> On 27.06.2011 11:16, Cui Lei wrote:
>>>>>>   Hi all,
>>>>>> I have gotten the uhci.mod and usbms.mod, then I insmoded them. But I
>>>>>> still can not see a usb device.
>>>>> What does "usb" (from usbtest.mod) say?
>>>>>
>>>>>> I set "debug=all" and
>>>>>> got the following results:
>>>>>>
>>>>>> /*****************************************************************************************************************************/
>>>>>>    1 grub>  insmod uhci
>>>>>>    2 [...]
>>>>>>    3 kern/dl.c:556: module name: uhci
>>>>>>    4
>>>>>>    5 kern/dl.c:557: init function: 0x7fe393ce
>>>>>>    6
>>>>>>    7 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3000
>>>>>>    8
>>>>>>    9 bus/usb/uhci.c:268: UHCI initialized
>>>>>>   10 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3020
>>>>>>   11
>>>>>>   12 bus/usb/uhci.c:268: UHCI initialized
>>>>>>   13 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3040
>>>>>>   14
>>>>>>   15 bus/usb/uhci.c:268: UHCI initialized
>>>>>>   16 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3060
>>>>>>   17
>>>>>>   18 bus/usb/uhci.c:268: UHCI initialized
>>>>>>   19 bus/usb/uhci.c:644: detect=0x480 port=0
>>>>>>   20
>>>>>>   21 bus/usb/uhci.c:644: detect=0x480 port=1
>>>>>>   22
>>>>>>   23 bus/usb/uhci.c:644: detect=0x493 port=0
>>>>>>   24
>>>>>>   25 bus/usb/uhci.c:586: enable=1 port=0
>>>>>>   26
>>>>>>   27 bus/usb/uhci.c:597: detect=0x493
>>>>>>   28
>>>>>>   29 bus/usb/uhci.c:606: reset completed
>>>>>>   30
>>>>>>   31 bus/usb/uhci.c:613: waiting for the port to be enabled
>>>>>>   32
>>>>>>   33 bus/usb/uhci.c:621:>3detect=0x497
>>>>>>   34
>>>>>>   35 bus/usb/usbtrans.c:43: control: reqtype=0x80 req=0x06 val=0x100
>>>>>> idx=0x00 size=18
>>>>>>   36
>>>>>>   37 bus/usb/uhci.c:402: transaction: endp=0, type=2, addr=0, toggle=0,
>>>>>> size=8 data=0x7fccc td=0x5ff87000
>>>>>>   38
>>>>>>   39 bus/usb/uhci.c:402: transaction: endp=0, type=0, addr=0, toggle=1,
>>>>>> size=18 data=0x5ff8d760 td=0x5ff87020
>>>>>>   40
>>>>>>   41 bus/usb/uhci.c:402: transaction: endp=0, type=1, addr=0, toggle=1,
>>>>>> size=0 data=0x0 td=0x5ff87040
>>>>>>   42
>>>>>>   43 bus/usb/uhci.c:476: setup transaction 0
>>>>>>   44
>>>>>>   45 bus/usb/uhci.c:482: initiate transaction
>>>>>>   46
>>>>>>   47 bus/usb/uhci.c:494:>t status=0x18800000 data=0x7fcc0 td=0x5ff87000
>>>>>>   48
>>>>>>   49 bus/usb/uhci.c:500: t status=0x18800000
>>>>>>   50
>>>>>>   51 bus/usb/uhci.c:494:>t status=0x18800000 data=0x7fcc0 td=0x5ff87000
>>>>>>   52
>>>>>>   53 bus/usb/uhci.c:500: t status=0x18800000
>>>>>>   54
>>>>>>   55 bus/usb/uhci.c:494:>t status=0x18800000 data=0x7fcc0 td=0x5ff87000
>>>>>>   56
>>>>>>   57 bus/usb/uhci.c:500: t status=0x18800000
>>>>>>   [...](retry...)
>>>>>>   bus/usb/uhci.c:541: transaction timed out
>>>>>>   bus/usb/uhci.c:551: transaction failed
>>>>>>
>>>>>> [...]
>>>>>>
>>>>>> 169 bus/usb/uhci.c:644: detect=0x480 port=1
>>>>>> 170
>>>>>> 171 bus/usb/uhci.c:676: registered
>>>>>> 172
>>>>>> 173 script/script.c:65: free 0x7fe73fd0
>>>>>> 174
>>>>>> 175 script/script.c:65: free 0x7fe74000
>>>>>> 176
>>>>>> 177 script/script.c:65: free 0x7fe74030
>>>>>> 178
>>>>>> 179 script/script.c:65: free 0x7fe73f80
>>>>>> 180
>>>>>> 181 script/script.c:65: free 0x7fe73fa0
>>>>>> 182 .
>>>>>> 183 script/script.c:65: free 0x7fe50620
>>>>>> 184
>>>>>> 185 script/script.c:65: free 0x7fe50570
>>>>>> 186
>>>>>> 187 script/script.c:65: free 0x7fe50590
>>>>>> /********************************************************************************************************/
>>>>>>
>>>>>> Can anyone give me some advices?
>>>>>> Thanks for your time.
>>>>>>
>>>>>> BRs,
>>>>>>
>>>>>> Rock.
>>>>>>
>>>>>>
>>>>>>
>>>>>>
>>>>>>> Thank you for you help, I searched them in my grub1.98 folder, but
>>>>>>> did not find any one. I found them in the grub1.99rc folder. I think
>>>>>>> may be I lost some configure option, but I built them with the same
>>>>>>> configure option:
>>>>>>>
>>>>>>> ./configure --with-platform=coreboot
>>>>>>>
>>>>>>>
>>>>>>>
>>>>>>>> On 23.06.2011 12:01, Cui Lei wrote:
>>>>>>>>> Hi all,
>>>>>>>>> I had build a coreboot with grub-1.98 as payload and I can use it to
>>>>>>>>> boot ubuntu11.04. Now I want to use it to boot
>>>>>>>>> the ubuntu11.04 liveUSB, but it seems the usb device can not be detected
>>>>>>>>> or grub don't do that, because when I
>>>>>>>>> type "ls", just get "memdisk" and "ata0". I don't know which module I
>>>>>>>>> need to add in.
>>>>>>>> usbms and uhci or ohci depending on USB controller
>>>>>>>>>   In addition, where can I get
>>>>>>>>> the detail about those grub2' modules ?
>>>>>>>>>
>>>>>>>>> BRs,
>>>>>>>>>
>>>>>>>>> Rock.
>>>>>>>>>
>>>>>>>>>
>>>>>>>>> _______________________________________________
>>>>>>>>> Grub-devel mailing list
>>>>>>>>> Grub-devel@gnu.org
>>>>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>>>>
>>>>>>>> _______________________________________________
>>>>>>>> Grub-devel mailing list
>>>>>>>> Grub-devel@gnu.org
>>>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>> _______________________________________________
>>>>>>> Grub-devel mailing list
>>>>>>> Grub-devel@gnu.org
>>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>> _______________________________________________
>>>>>> Grub-devel mailing list
>>>>>> Grub-devel@gnu.org
>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--------------060101030707000302050300
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <meta content="text/html; charset=UTF-8" http-equiv="Content-Type">
  </head>
  <body text="#000000" bgcolor="#ffffff">
    I had tried to use the grub1.99rc2 as a payload of coreboot at the
    beginning, but it can not boot my machine,  so I changed to 1.98,
    then booting succeed. I want to insmod the uhci.mod and usbms.mod to
    support USB, <br>
    but they are not exit in my build folder. If I run "configure" with
    "--with-platform=pc", they will be there, but <br>
    with "--with-platform=coreboot", I can not found them. I don't know
    what should I do to get them for i386-coreboot, so I use the two
    modules which were built with "--with-platform=pc" in my
    payload.elf. <br>
    Surprising, they can be insmoded and run in the grub-shell , but
    unfortunately, I got those logs, they can not<br>
    work.<br>
    <br>
    <br>
    <blockquote cite="mid:4E095F02.9050504@gmail.com" type="cite">
      <pre wrap="">On 28.06.2011 03:19, Rock Cui wrote:
</pre>
      <blockquote type="cite">
        <pre wrap="">COREBOOTV4   GRUB1.98

</pre>
      </blockquote>
      <pre wrap="">USB in 1.98 has a lot of problems. Please use something more recent.
Ideally HEAD
</pre>
      <blockquote type="cite">
        <blockquote type="cite">
          <pre wrap="">Which GRUB version is it?
</pre>
          <blockquote type="cite">
            <blockquote type="cite">
              <pre wrap="">On 27.06.2011 11:16, Cui Lei wrote:
</pre>
              <blockquote type="cite">
                <pre wrap=""> Hi all,
I have gotten the uhci.mod and usbms.mod, then I insmoded them. But I
still can not see a usb device.
</pre>
              </blockquote>
              <pre wrap="">What does "usb" (from usbtest.mod) say?

</pre>
              <blockquote type="cite">
                <pre wrap="">I set "debug=all" and
got the following results:

/*****************************************************************************************************************************/
  1 grub&gt; insmod uhci
  2 [...]
  3 kern/dl.c:556: module name: uhci
  4
  5 kern/dl.c:557: init function: 0x7fe393ce
  6
  7 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3000
  8
  9 bus/usb/uhci.c:268: UHCI initialized
 10 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3020
 11
 12 bus/usb/uhci.c:268: UHCI initialized
 13 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3040
 14
 15 bus/usb/uhci.c:268: UHCI initialized
 16 bus/usb/uhci.c:178: class=0x0c 0x03 interface 0x00 base=0x3060
 17
 18 bus/usb/uhci.c:268: UHCI initialized
 19 bus/usb/uhci.c:644: detect=0x480 port=0
 20
 21 bus/usb/uhci.c:644: detect=0x480 port=1
 22
 23 bus/usb/uhci.c:644: detect=0x493 port=0
 24
 25 bus/usb/uhci.c:586: enable=1 port=0
 26
 27 bus/usb/uhci.c:597: detect=0x493
 28
 29 bus/usb/uhci.c:606: reset completed
 30
 31 bus/usb/uhci.c:613: waiting for the port to be enabled
 32
 33 bus/usb/uhci.c:621: &gt;3detect=0x497
 34
 35 bus/usb/usbtrans.c:43: control: reqtype=0x80 req=0x06 val=0x100
idx=0x00 size=18
 36
 37 bus/usb/uhci.c:402: transaction: endp=0, type=2, addr=0, toggle=0,
size=8 data=0x7fccc td=0x5ff87000
 38
 39 bus/usb/uhci.c:402: transaction: endp=0, type=0, addr=0, toggle=1,
size=18 data=0x5ff8d760 td=0x5ff87020
 40
 41 bus/usb/uhci.c:402: transaction: endp=0, type=1, addr=0, toggle=1,
size=0 data=0x0 td=0x5ff87040
 42
 43 bus/usb/uhci.c:476: setup transaction 0
 44
 45 bus/usb/uhci.c:482: initiate transaction
 46
 47 bus/usb/uhci.c:494: &gt;t status=0x18800000 data=0x7fcc0 td=0x5ff87000
 48
 49 bus/usb/uhci.c:500: t status=0x18800000
 50
 51 bus/usb/uhci.c:494: &gt;t status=0x18800000 data=0x7fcc0 td=0x5ff87000
 52
 53 bus/usb/uhci.c:500: t status=0x18800000
 54
 55 bus/usb/uhci.c:494: &gt;t status=0x18800000 data=0x7fcc0 td=0x5ff87000
 56
 57 bus/usb/uhci.c:500: t status=0x18800000
 [...](retry...)
 bus/usb/uhci.c:541: transaction timed out
 bus/usb/uhci.c:551: transaction failed

[...]

169 bus/usb/uhci.c:644: detect=0x480 port=1
170
171 bus/usb/uhci.c:676: registered
172
173 script/script.c:65: free 0x7fe73fd0
174
175 script/script.c:65: free 0x7fe74000
176
177 script/script.c:65: free 0x7fe74030
178
179 script/script.c:65: free 0x7fe73f80
180
181 script/script.c:65: free 0x7fe73fa0
182 .
183 script/script.c:65: free 0x7fe50620
184
185 script/script.c:65: free 0x7fe50570
186
187 script/script.c:65: free 0x7fe50590
/********************************************************************************************************/

Can anyone give me some advices?
Thanks for your time.

BRs,

Rock.




</pre>
                <blockquote type="cite">
                  <pre wrap="">Thank you for you help, I searched them in my grub1.98 folder, but
did not find any one. I found them in the grub1.99rc folder. I think
may be I lost some configure option, but I built them with the same
configure option:

./configure --with-platform=coreboot



</pre>
                  <blockquote type="cite">
                    <pre wrap="">On 23.06.2011 12:01, Cui Lei wrote:
</pre>
                    <blockquote type="cite">
                      <pre wrap="">Hi all,
I had build a coreboot with grub-1.98 as payload and I can use it to
boot ubuntu11.04. Now I want to use it to boot
the ubuntu11.04 liveUSB, but it seems the usb device can not be detected
or grub don't do that, because when I
type "ls", just get "memdisk" and "ata0". I don't know which module I
need to add in.
</pre>
                    </blockquote>
                    <pre wrap="">usbms and uhci or ohci depending on USB controller
</pre>
                    <blockquote type="cite">
                      <pre wrap=""> In addition, where can I get
the detail about those grub2' modules ?

BRs,

Rock.


_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>

</pre>
                    </blockquote>
                    <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
                  </blockquote>
                  <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
                </blockquote>
                <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
              </blockquote>
              <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
            </blockquote>
            <pre wrap="">_______________________________________________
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

_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
      </blockquote>
      <pre wrap="">

</pre>
      <pre wrap="">
<fieldset class="mimeAttachmentHeader"></fieldset>
_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------060101030707000302050300--

